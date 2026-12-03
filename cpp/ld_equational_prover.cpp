// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2026 Alexander Stephen Donahue
//
// Modern C++20 (-std=c++20 -Wall -Wextra -Werror) Left-Distributive Equational
// Rewrite & Meet-in-the-Middle Proof Synthesizer.
//
// Reads a corpus of equational laws over variables {x, y, z, w} and a list of
// candidate implication pairs (i, j), performs traced bidirectional rewrite
// search using LD (a*(b*c) = (a*b)*(a*c)) plus hypothesis law E_i, and emits
// exact step-by-step proof traces translatable 1-to-1 into zero-Classical.choice
// Lean 4 calc/rw proof terms.

#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <queue>
#include <sstream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

struct Term {
    int var; // 0=x, 1=y, 2=z, 3=w, -1=op
    int left;
    int right;
    int size;
    std::string repr;
};

struct TermPool {
    std::vector<Term> nodes;
    std::unordered_map<std::string, int> intern;

    TermPool() {
        const char* names[4] = {"x", "y", "z", "w"};
        for (int i = 0; i < 4; ++i) {
            Term t{i, -1, -1, 1, names[i]};
            int id = static_cast<int>(nodes.size());
            nodes.push_back(t);
            intern[t.repr] = id;
        }
    }

    int mk_op(int l, int r) {
        std::string s = "(" + nodes[l].repr + "*" + nodes[r].repr + ")";
        auto it = intern.find(s);
        if (it != intern.end()) return it->second;
        int id = static_cast<int>(nodes.size());
        nodes.push_back(Term{-1, l, r, nodes[l].size + nodes[r].size, s});
        intern.emplace(s, id);
        return id;
    }

    int parse_rec(const std::string& s, size_t& pos) {
        while (pos < s.size() && (s[pos] == ' ' || s[pos] == '\t')) ++pos;
        if (pos >= s.size()) return 0;
        if (s[pos] == '(') {
            ++pos;
            int l = parse_rec(s, pos);
            while (pos < s.size() && (s[pos] == ' ' || s[pos] == '\t')) ++pos;
            if (pos < s.size() && s[pos] == '*') ++pos;
            int r = parse_rec(s, pos);
            while (pos < s.size() && (s[pos] == ' ' || s[pos] == '\t')) ++pos;
            if (pos < s.size() && s[pos] == ')') ++pos;
            return mk_op(l, r);
        }
        char c = s[pos++];
        if (c == 'x') return 0;
        if (c == 'y') return 1;
        if (c == 'z') return 2;
        if (c == 'w') return 3;
        return 0;
    }

    int parse(const std::string& s) {
        size_t p = 0;
        return parse_rec(s, p);
    }

    int subst(int id, const int map[4]) {
        const Term t = nodes[id];
        if (t.var >= 0) return map[t.var];
        int nl = subst(t.left, map);
        int nr = subst(t.right, map);
        return mk_op(nl, nr);
    }

    bool match(int pat, int term, int env[4]) const {
        const Term& p = nodes[pat];
        if (p.var >= 0) {
            if (env[p.var] == -1) {
                env[p.var] = term;
                return true;
            }
            return env[p.var] == term;
        }
        const Term& t = nodes[term];
        if (t.var >= 0) return false;
        return match(p.left, t.left, env) && match(p.right, t.right, env);
    }

    std::string to_lean(int id) const {
        const Term& t = nodes[id];
        if (t.var >= 0) return t.repr;
        return "(op " + to_lean(t.left) + " " + to_lean(t.right) + ")";
    }
};

struct Law {
    int id;
    std::string name;
    int lhs;
    int rhs;
    bool uses_var[4];
};

struct Step {
    int prev_term;
    std::string rule;  // "ld_fwd", "ld_bwd", "hyp_fwd", "hyp_bwd"
    std::string path;  // sequence of 'L'/'R'
    int env[4];        // variable instantiation
    int next_term;
};

static void mark_vars(const TermPool& pool, int id, bool used[4]) {
    const Term& t = pool.nodes[id];
    if (t.var >= 0) {
        used[t.var] = true;
    } else {
        mark_vars(pool, t.left, used);
        mark_vars(pool, t.right, used);
    }
}

static void collect_subterms(const TermPool& pool, int id, std::vector<int>& out) {
    if (std::find(out.begin(), out.end(), id) == out.end()) out.push_back(id);
    const Term& t = pool.nodes[id];
    if (t.var < 0) {
        collect_subterms(pool, t.left, out);
        collect_subterms(pool, t.right, out);
    }
}

struct RewriteCandidate {
    int next_term;
    std::string rule;
    std::string path;
    int env[4];
};

static int replace_at_path(TermPool& pool, int root, const std::string& path, size_t idx, int repl) {
    if (idx == path.size()) return repl;
    const Term t = pool.nodes[root];
    if (path[idx] == 'L') {
        int nl = replace_at_path(pool, t.left, path, idx + 1, repl);
        return pool.mk_op(nl, t.right);
    } else {
        int nr = replace_at_path(pool, t.right, path, idx + 1, repl);
        return pool.mk_op(t.left, nr);
    }
}

static void dfs_apply(
    TermPool& pool,
    int root,
    int cur,
    const std::string& path,
    int pat_lhs,
    int pat_rhs,
    const bool rhs_uses[4],
    const std::string& rule_name,
    const std::vector<int>& extra_atoms,
    int max_size,
    std::vector<RewriteCandidate>& out
) {
    int env[4] = {-1, -1, -1, -1};
    if (pool.match(pat_lhs, cur, env)) {
        std::vector<int> unbound;
        for (int v = 0; v < 4; ++v) {
            if (rhs_uses[v] && env[v] == -1) unbound.push_back(v);
        }
        if (unbound.empty()) {
            int repl = pool.subst(pat_rhs, env);
            int nr = replace_at_path(pool, root, path, 0, repl);
            if (pool.nodes[nr].size <= max_size && nr != root) {
                out.push_back(RewriteCandidate{nr, rule_name, path, {env[0], env[1], env[2], env[3]}});
            }
        } else if (unbound.size() == 1) {
            int uv = unbound[0];
            for (int atom : extra_atoms) {
                env[uv] = atom;
                int repl = pool.subst(pat_rhs, env);
                int nr = replace_at_path(pool, root, path, 0, repl);
                if (pool.nodes[nr].size <= max_size && nr != root) {
                    out.push_back(RewriteCandidate{nr, rule_name, path, {env[0], env[1], env[2], env[3]}});
                }
            }
        } else if (unbound.size() == 2 && extra_atoms.size() <= 5) {
            int u0 = unbound[0], u1 = unbound[1];
            for (int a0 : extra_atoms) {
                env[u0] = a0;
                for (int a1 : extra_atoms) {
                    env[u1] = a1;
                    int repl = pool.subst(pat_rhs, env);
                    int nr = replace_at_path(pool, root, path, 0, repl);
                    if (pool.nodes[nr].size <= max_size && nr != root) {
                        out.push_back(RewriteCandidate{nr, rule_name, path, {env[0], env[1], env[2], env[3]}});
                    }
                }
            }
        }
    }
    const Term t = pool.nodes[cur];
    if (t.var < 0) {
        dfs_apply(pool, root, t.left, path + "L", pat_lhs, pat_rhs, rhs_uses, rule_name, extra_atoms, max_size, out);
        dfs_apply(pool, root, t.right, path + "R", pat_lhs, pat_rhs, rhs_uses, rule_name, extra_atoms, max_size, out);
    }
}

static void apply_rule_at_all_pos(
    TermPool& pool,
    int root,
    int pat_lhs,
    int pat_rhs,
    const bool rhs_uses[4],
    const std::string& rule_name,
    const std::vector<int>& extra_atoms,
    int max_size,
    std::vector<RewriteCandidate>& out
) {
    dfs_apply(pool, root, root, "", pat_lhs, pat_rhs, rhs_uses, rule_name, extra_atoms, max_size, out);
}

struct ProofResult {
    bool found;
    std::vector<Step> steps;
};

static ProofResult find_proof(
    TermPool& pool,
    const Law& hyp,
    const Law& goal,
    int ld_lhs,
    int ld_rhs,
    int max_nodes,
    int max_size
) {
    if (goal.lhs == goal.rhs) return {true, {}};

    bool ld_vars[4] = {true, true, true, false};
    bool hyp_lhs_vars[4] = {false, false, false, false};
    bool hyp_rhs_vars[4] = {false, false, false, false};
    mark_vars(pool, hyp.lhs, hyp_lhs_vars);
    mark_vars(pool, hyp.rhs, hyp_rhs_vars);

    std::vector<int> atoms;
    collect_subterms(pool, goal.lhs, atoms);
    collect_subterms(pool, goal.rhs, atoms);
    for (int v = 0; v < 4; ++v) {
        if (goal.uses_var[v] && std::find(atoms.begin(), atoms.end(), v) == atoms.end()) {
            atoms.push_back(v);
        }
    }
    if (atoms.size() > 6) atoms.resize(6);

    std::unordered_map<int, Step> fwd_parent;
    std::unordered_map<int, Step> bwd_parent;
    std::queue<int> qf, qb;

    fwd_parent[goal.lhs] = Step{-1, "", "", {-1,-1,-1,-1}, goal.lhs};
    bwd_parent[goal.rhs] = Step{-1, "", "", {-1,-1,-1,-1}, goal.rhs};
    qf.push(goal.lhs);
    qb.push(goal.rhs);

    int meet = -1;
    int expanded = 0;

    auto expand_one = [&](std::queue<int>& q,
                          std::unordered_map<int, Step>& mine,
                          const std::unordered_map<int, Step>& other) -> int {
        if (q.empty()) return -1;
        int cur = q.front();
        q.pop();
        ++expanded;
        std::vector<RewriteCandidate> cands;
        apply_rule_at_all_pos(pool, cur, hyp.lhs, hyp.rhs, hyp_rhs_vars, "hyp_fwd", atoms, max_size, cands);
        apply_rule_at_all_pos(pool, cur, hyp.rhs, hyp.lhs, hyp_lhs_vars, "hyp_bwd", atoms, max_size, cands);
        apply_rule_at_all_pos(pool, cur, ld_lhs, ld_rhs, ld_vars, "ld_fwd", atoms, max_size, cands);
        apply_rule_at_all_pos(pool, cur, ld_rhs, ld_lhs, ld_vars, "ld_bwd", atoms, max_size, cands);
        for (const auto& rc : cands) {
            if (mine.find(rc.next_term) == mine.end()) {
                Step st{cur, rc.rule, rc.path, {rc.env[0], rc.env[1], rc.env[2], rc.env[3]}, rc.next_term};
                mine[rc.next_term] = st;
                if (other.find(rc.next_term) != other.end()) {
                    return rc.next_term;
                }
                q.push(rc.next_term);
            }
        }
        return -1;
    };

    while ((!qf.empty() || !qb.empty()) && expanded < max_nodes) {
        if (!qf.empty() && (qb.empty() || qf.size() <= qb.size())) {
            meet = expand_one(qf, fwd_parent, bwd_parent);
            if (meet != -1) break;
        } else {
            meet = expand_one(qb, bwd_parent, fwd_parent);
            if (meet != -1) break;
        }
    }

    if (meet == -1) return {false, {}};

    std::vector<Step> fwd_steps;
    int cur = meet;
    while (cur != goal.lhs) {
        Step st = fwd_parent[cur];
        fwd_steps.push_back(st);
        cur = st.prev_term;
    }
    std::reverse(fwd_steps.begin(), fwd_steps.end());

    auto invert_rule = [](const std::string& r) -> std::string {
        if (r == "hyp_fwd") return "hyp_bwd";
        if (r == "hyp_bwd") return "hyp_fwd";
        if (r == "ld_fwd") return "ld_bwd";
        return "ld_fwd";
    };
    cur = meet;
    while (cur != goal.rhs) {
        Step st = bwd_parent[cur];
        Step inv{cur, invert_rule(st.rule), st.path, {st.env[0], st.env[1], st.env[2], st.env[3]}, st.prev_term};
        fwd_steps.push_back(inv);
        cur = st.prev_term;
    }
    return {true, fwd_steps};
}

static std::string json_escape(const std::string& s) {
    std::string out;
    for (char c : s) {
        if (c == '"' || c == '\\') out.push_back('\\');
        out.push_back(c);
    }
    return out;
}

int main(int argc, char** argv) {
    if (argc < 4) {
        std::cerr << "Usage: ld_equational_prover <laws.tsv> <pairs.tsv> <out_proofs.json> [max_nodes] [max_size]\n";
        return 2;
    }
    int max_nodes = (argc >= 5) ? std::stoi(argv[4]) : 1600;
    int max_size = (argc >= 6) ? std::stoi(argv[5]) : 11;

    TermPool pool;
    int ld_lhs = pool.parse("(x*(y*z))");
    int ld_rhs = pool.parse("((x*y)*(x*z))");

    std::vector<Law> laws;
    {
        std::ifstream f(argv[1]);
        if (!f) { std::cerr << "Cannot open laws file\n"; return 1; }
        std::string line;
        while (std::getline(f, line)) {
            if (line.empty() || line[0] == '#') continue;
            std::istringstream iss(line);
            Law lw{};
            std::string slhs, srhs;
            if (!(iss >> lw.id >> lw.name >> slhs >> srhs)) continue;
            lw.lhs = pool.parse(slhs);
            lw.rhs = pool.parse(srhs);
            for (int v = 0; v < 4; ++v) lw.uses_var[v] = false;
            mark_vars(pool, lw.lhs, lw.uses_var);
            mark_vars(pool, lw.rhs, lw.uses_var);
            laws.push_back(lw);
        }
    }

    std::vector<std::pair<int, int>> pairs;
    {
        std::ifstream f(argv[2]);
        if (!f) { std::cerr << "Cannot open pairs file\n"; return 1; }
        int a, b;
        while (f >> a >> b) pairs.emplace_back(a, b);
    }

    std::ofstream out(argv[3]);
    if (!out) { std::cerr << "Cannot open output JSON\n"; return 1; }
    std::vector<std::string> entries;
    int proved = 0, failed = 0;
    for (auto [i, j] : pairs) {
        if (i < 0 || j < 0 || i >= static_cast<int>(laws.size()) || j >= static_cast<int>(laws.size())) continue;
        ProofResult pr = find_proof(pool, laws[i], laws[j], ld_lhs, ld_rhs, max_nodes, max_size);
        if (pr.found) {
            ++proved;
            std::ostringstream oss;
            oss << "    {\"from\": " << i << ", \"to\": " << j << ", \"steps\": [";
            for (size_t k = 0; k < pr.steps.size(); ++k) {
                const auto& st = pr.steps[k];
                if (k > 0) oss << ", ";
                oss << "{\"rule\": \"" << st.rule << "\", \"path\": \"" << st.path
                    << "\", \"lhs_lean\": \"" << json_escape(pool.to_lean(st.prev_term))
                    << "\", \"rhs_lean\": \"" << json_escape(pool.to_lean(st.next_term))
                    << "\", \"env\": [";
                for (int v = 0; v < 4; ++v) {
                    if (v > 0) oss << ", ";
                    oss << "\"" << (st.env[v] >= 0 ? json_escape(pool.to_lean(st.env[v])) : "x") << "\"";
                }
                oss << "]}";
            }
            oss << "]}";
            entries.push_back(oss.str());
        } else {
            ++failed;
        }
    }
    out << "{\n  \"proved_count\": " << proved << ",\n  \"unproved_count\": " << failed << ",\n  \"proofs\": [\n";
    for (size_t k = 0; k < entries.size(); ++k) {
        if (k > 0) out << ",\n";
        out << entries[k];
    }
    out << "\n  ]\n}\n";
    std::cout << "{\"mode\": \"cpp20_prover\", \"laws\": " << laws.size()
              << ", \"pairs_attempted\": " << pairs.size()
              << ", \"proved\": " << proved << ", \"unproved\": " << failed << "}\n";
    return 0;
}
