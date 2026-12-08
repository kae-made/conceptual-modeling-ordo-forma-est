# Category-Theoretic Foundations of Dynamic Modeling: State Transitions, Data-Flow Action Models, Universal Execution Semantics, and Isomorphism with Physical Field Theories

## Abstract
In my preceding papers (Paper 0 and Paper 1) \cite{ota2026paper0,ota2026paper1}, I established an ontology grounded in relations (span structures) rather than isolated objects, formalized a Universe partitioned into multiple "Fields of Sense" connected by "Bridges," and proved that the static semantic structure of a single Field of Sense (the Conceptual Information Model) is rigorously represented as a finitely complete and finitely cocomplete quotient 2-category $\mathcal{C} \equiv CG/\mathcal{R}$. Given that the conceptual information model provides the necessary and sufficient formal conditions for static existence, state changes occurring over that domain (state models and action models) must likewise be formulated upon the conceptual information model. However, merely specifying state transitions and actions leaves them inert; rigorous constraints governing how they causally transition (execute) without contradiction—namely, **Execution Semantics**—are indispensable.

The present paper (Paper 2) formalizes dynamic behavior (Dynamics) arising over a static schema category $\mathcal{C}$ in category-theoretic terms and proves four foundational propositions. First, **execution semantics can be defined universally and uniquely upon the abstract form of the conceptual information model itself ($\mathcal{C}_{\mathrm{FORM}}$), without inspecting the domain-specific business or physical semantics of any individual Field of Sense** (Universal Execution Semantics Theorem). Second, data-flow action models constructed as directed acyclic graphs (DAGs) from primitive process components, together with their **formal textual syntax (Action Language)** and external boundary interfaces (**Domain Functions**), form a **homotopically closed symmetric monoidal category ($\mathcal{DF}$)** equipped with sequential and parallel composition, and preserve all static schema invariants along any regular execution trajectory that avoids singularities (`Can't Happen` transitions or division by zero collapsing to the initial object $0$). Third, in exact symmetry with the static domain (Paper 1), this dynamic formalism satisfies **dynamic expressive completeness, categorical isomorphism across representational variations, and asymptotic convergence under cognitive finitude via abduction**, while also capturing **continuous dynamics without information loss** through projective limits and sheaf gluing of boundary-condition aspects. Fourth, **the integrated modeling architecture—comprising the Conceptual Information Model, State Model, Action Model, Domain Functions, and Universal Execution Semantics—is mathematically isomorphic to the formal structure of physical field theories** (configuration space, phase space with singularities, equations of motion, boundary conditions/external forces, and universal principles of time evolution and causality).

---

## 1. Introduction

### 1.1 Background and Problem Statement: From Static Structural Skeletons to State Transitions and Universal Execution Semantics
In my preceding papers, starting from an ontology in which relations (span structures) rather than standalone objects ("things") serve as the primary substrate of reality, I formalized how the world is partitioned into a Universe $\mathcal{U}$ comprising multiple "Fields of Sense" connected via "Bridges" (Paper 0) \cite{ota2026paper0}, and proved that the static semantic structure of a single Field of Sense (the Conceptual Information Model) exists constructively as a quotient 2-category $\mathcal{C} \equiv CG/\mathcal{R}$ satisfying expressive completeness, existence, categorical isomorphism, and asymptotic convergence (Paper 1) \cite{ota2026paper1}.

Paper 1 established the "static form of existence (structural skeleton)" within a single Field of Sense. Since the conceptual information model provides the necessary and sufficient formal conditions for meaningful static existence, models describing state changes over that domain (state models and data-flow action models) must necessarily be formulated upon the conceptual information model (schema category $\mathcal{C}$). The causal chain in which new individual instances are created, existing instances transition across states, semantic links are reconfigured, and instances eventually terminate is formalized in functorial semantics as a structure-preserving transition from an instance functor $\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C})$ at step $n$ to $\mathcal{F}_{n+1} \in \mathrm{Valid}(\mathcal{C})$ at step $n+1$.

**Remark 1.1 (Exclusion of Spacetime from Pure Conceptual Models and Terminological Convention):**
Within the pure mathematical formalism of conceptual information models, state models, and action models, there exists no *a priori* coordinate system of physical "time" or "space." What exists internally is solely structural linkage via relations (spans) and the causal partial order of state transitions induced by events ($\mathcal{F}_n \to \mathcal{F}_{n+1}$). Accordingly, Sections 2–4 formulate dynamic models without presupposing physical spacetime, using terms such as "transition step" or (purely for expository convenience) "chronological sequence / temporal evolution" to denote causal ordering. Physical time enters only externally as "timer events" supplied by the external entity $\mathcal{EE}_{\mathrm{Time}}$, and correspondence with physical spacetime and physical field theories is established explicitly in Sections 5.5 and 5.6.

However, merely specifying state transitions and actions renders a model meaningless. Unless constraints are given governing how static and dynamic models behave—that is, in what causal order and under what execution rules they evolve—the behavior of the model remains undetermined; without execution semantics, a specified model is merely a blueprint on paper. Crucially, **execution semantics need not inspect the concrete semantic content of any individual Field of Sense (whether commercial or physical); it can be defined universally upon the formal structure of the conceptual information model, state model, and action model itself ($\mathcal{C}_{\mathrm{FORM}}$)**.

Furthermore, any theory purporting to describe the real world must recognize that **models containing internal singularities—such as `Can't Happen` transitions, division by zero, or out-of-bounds domain operations that collapse to the initial object $0$ (empty space)—must be admitted as valid model specifications**. In real-world business and social domains, due to the cognitive finitude of modelers (specifiers), it is reasonable to recognize that countless operational models run in production while harboring latent structural defects (singularities) that have simply not yet been triggered, but will cause organizational or system breakdown the moment the fatal event sequence occurs. Likewise, in physical Fields of Sense, reaching the boundary of an equation's domain of definition (a singularity) manifests as a **phase transition**, where the current schema category collapses and the system transitions into a distinct Field of Sense governed by a new schema. By admitting singularities (morphisms into $0$) as legitimate structural components rather than artificially banning them, this framework faithfully captures the real world—including breakdowns and phase transitions—rather than an idealized toy universe.

### 1.2 Four Foundational Questions in Dynamic Modeling
Based on this problem setting, the present paper (Paper 2) provides affirmative mathematical answers to four foundational questions:

1. **Expressive Completeness, Isomorphism, Asymptotic Refinement, and Discrete Representation of Continuous Dynamics:** In symmetry with the static domain (Paper 1), can the formalism of **state models** (comprising active/final states and `Ignore`/`Can't Happen` singularities) coupled with **data-flow action models** built from primitive process components adequately represent every computable and realistic state evolution and concurrent process (Dynamic Expressive Completeness)? Moreover, do distinct representations reduce to categorical equivalence (Isomorphism), can finite human minds asymptotically converge to the true dynamic model via abduction, and can projective limits and sheaf gluing of boundary-condition aspects capture continuous dynamics without information loss?
2. **Isomorphism between Formal Textual Syntax and Diagrammatic Representation:** Can data-flow action models be expressed not only as visual string diagrams, but also via a rigorous context-free textual grammar (Action Language) that is categorically isomorphic to the diagrammatic representation (Syntax–Semantics Isomorphism)?
3. **Universal Execution Semantics and Homotopical Monoidal Closure:** When universal execution semantics is defined solely over the abstract form of the conceptual information model, state model, and action model ($\mathcal{C}_{\mathrm{FORM}}$) without inspecting domain-specific content, do state transitions, data-flow actions, and domain functions close consistently as a **homotopically closed symmetric monoidal category ($\mathcal{DF}$)** equipped with sequential ($\circ$) and parallel ($\otimes$) composition, while preserving all static schema invariants along any singularity-free regular execution trajectory?
4. **Structural Isomorphism with Physical Field Theories:** Is the entire modeling architecture—comprising the Conceptual Information Model (configuration space), State Model (phase space and singularities), Action Model (equations of motion), Domain Functions (boundary conditions and external forces), and Universal Execution Semantics (universal laws of time evolution and causality)—mathematically isomorphic to the formal structure of physical theories containing equations of motion?

### 1.3 Paradigm Shift and Structure of This Paper
In conventional object-oriented programming (OOP), systems are typically designed by encapsulating data and behavior (methods) inside individual objects and chaining synchronous method calls. However, under a relation-based ontology (Paper 0 and Paper 1), invariants such as multiplicities and referential integrity are defined not locally inside a single instance, but globally across the entire Field of Sense ($\mathcal{F} \in \mathrm{Valid}(\mathcal{C})$). Consequently, organizing actions attached to target states as atomic transformations updating the entire Field of Sense ($\mathcal{F}_n \to \mathcal{F}_{n+1}$) is a mathematical necessity for preserving relational consistency (a category-theoretic elevation of the Shlaer–Mellor method and Executable UML \cite{shlaer1992,mellor2002}).

The remainder of this paper is organized as follows:
* **Section 2 (Category-Theoretic Formalization of State Models and Object Lifecycles)** formalizes typed events grounded in $\mathcal{C}$ (creation events, instance events, and timer events, together with supplemental data), state machines held by every instance, active and final states, `Ignore` (identity morphisms) and `Can't Happen` singularities, Moore normal form actions, and the isomorphism between event-driven execution semantics (with timer event binding and self-event priority) and local inertial frames (proper time and light-cone causality).
* **Section 3 (Data-Flow Action Models, Formal Textual Syntax, and the Symmetric Monoidal Category $\mathcal{DF}$)** derives the 16 orthogonal primitive process components uniquely from Paper 1, defines the formal textual syntax (New OAL / SSA grammar) and proves its isomorphism with acyclic string diagrams, establishes termination via acyclicity (DAG), and defines **Domain Functions** as external boundary interfaces connecting Bridges (Paper 0) and Transformations (Paper 3).
* **Section 4 (Universal Execution Semantics and Boundary-Condition Aspects)** defines Universal Execution Semantics over the form category $\mathcal{C}_{\mathrm{FORM}}$ via four axioms (including aspect pullbacks $\mathcal{M} \times_{\mathcal{C}_{\mathrm{FORM}}} \mathcal{V}$), proving dynamic invariant preservation along regular trajectories and characterizing breakdown and phase transitions at singularities.
* **Section 5 (Meta-Theorems of Dynamic Modeling, Discrete Representation of Continuous Dynamics, and Isomorphism with Physical Field Theories)** proves the four dynamic meta-theorems (completeness, homotopical monoidal existence, isomorphism, and asymptotic convergence), the discrete representation theorem for continuous dynamics via projective limits and sheaves, and the isomorphism theorem with physical field theories.

* **Section 6 (Practical Implications and Conclusion)** discusses practical implications for executable modeling (including AI code verification) and outlines the transition to structural transformations with Green's function isomorphism (Paper 3) and the universal ontology of conceptual modeling encompassing the holographic principle (Paper 4).

---

## 2. Category-Theoretic Formalization of State Models and Object Lifecycles

### 2.1 Typed Events Grounded in the Static Schema Category $\mathcal{C}$
In my preceding paper (Paper 1) \cite{ota2026paper1}, I proved that the static semantic structure (the form of existence) of a single Field of Sense is adequately and necessarily governed by a quotient 2-category $\mathcal{C} \equiv CG/\mathcal{R}$ equipped with conceptual classes, seven strictly closed data types, monic identifiers, bidirectional relationships bearing four multiplicities and semantic phrases, exclusive coproduct decompositions (`Is-a`), and associative classes. Since semantic structure is governed by the conceptual information model, state changes ("Dynamics") occurring over that domain must likewise be formulated upon the conceptual information model.

Inputs that trigger state changes are defined as **Events** belonging to conceptual classes.

**Definition 2.1 (Typed Event Spaces and Supplemental Data)**
For each conceptual class $A \in \mathcal{K}$ in the schema category $\mathcal{C}$, a finite set of event labels $\mathcal{E}_A$ triggering state transitions on instances of $A$ is defined. Each event $e \in \mathcal{E}_A$ is partitioned exclusively into two disjoint subsets according to the existential status of its target entity:
$$\mathcal{E}_A = \mathcal{E}_A^{\mathrm{create}} \sqcup \mathcal{E}_A^{\mathrm{inst}}$$
1. **Creation Events ($e \in \mathcal{E}_A^{\mathrm{create}}$):** Events that instantiate a new entity not yet present in the Field of Sense. Because no target individual exists prior to execution, creation events carry no target identifier, carrying solely the supplemental data required to enter an initial state and initialize property values.
2. **Instance Events ($e \in \mathcal{E}_A^{\mathrm{inst}}$):** Events directed at a specific existing individual $a \in \mathcal{F}_n(A)$ already present in the Field of Sense. They carry an identifier value $\mathcal{F}_n(\alpha_I)(a)$ (Paper 1, Axiom C-1) to uniquely resolve the target individual, together with event-specific supplemental data.

**Supplemental Data and Input Connection to Action Models:**
For every event $e \in \mathcal{E}_A$, the argument tuple $\mathbf{d} \in \prod_{j=1}^m \mathcal{F}(T_j)$ carried by the event is defined as **Supplemental Data** strictly typed by the exact same static data-type space $\mathcal{D}_{\mathrm{static}}$ as the conceptual information model (Paper 1, Section 2.5) (a pure signal event carrying no data corresponds to the empty product $m=0$, i.e., the monoidal unit $I$). The moment event $e$ determines a target state $s' \in \Sigma_A$, this supplemental data $\mathbf{d}$ is fed directly as the **initial input data-flow wires (boundary input resources)** into the data-flow action model $\mathcal{A}_{s'}$ (Section 3) attached to state $s'$ (when multiple distinct events transition into the same target state $s'$, the input signature accepted by $\mathcal{A}_{s'}$ is uniquely constrained to the common data-type tuple shared across all incoming events).

Furthermore, the passage of time itself is not an external absolute clock forcibly driving entities in lockstep; rather, it is supplied by the external entity $\mathcal{EE}_{\mathrm{Time}}$ as **Timer Events ($e_{\mathrm{time}} \in \mathcal{E}_A^{\mathrm{inst}}$)** bound to individual instances on completely equal footing with domain or physical events.

---

### 2.2 State Machines Held by Every Instance and Lifecycles (Persistence and Termination)
In Paper 1 (Proposition 2.1: Category of Elements $\int \mathcal{F}$), a conceptual class $A \in \mathcal{K}$ was formalized as the existential template for individual instances $a \in \mathcal{F}(A)$. From this type–instance correspondence, whenever a state model governing state-transition rules is defined for conceptual class $A$, it follows as a direct logical consequence that **every individual instance instantiated from $A$ possesses its own independent state machine**.

**Definition 2.2 (Conceptual Class State Models and Exclusive Coproduct State Spaces)**
Each conceptual class $A \in \mathcal{K}$ is equipped with a deterministic state model serving as the behavioral template for its instances:
$$M_A = \left(\Sigma_A,\, \mathcal{E}_A,\, \delta_A,\, \{\mathcal{A}_s\}_{s \in \Sigma_A}\right)$$
The finite state set $\Sigma_A$ is partitioned as a disjoint union of two mutually exclusive subsets according to the existential outcome of the instance after transition:
$$\Sigma_A = \Sigma_A^{\mathrm{active}} \sqcup \Sigma_A^{\mathrm{final}}$$
1. **Active / Persistent States ($s \in \Sigma_A^{\mathrm{active}}$):** States in which the instance $a$ continues to exist in $\mathcal{F}_{n+1}(A)$ after transition and action completion, remaining receptive to subsequent events.
2. **Final / Deletion States ($s \in \Sigma_A^{\mathrm{final}}$):** Terminal states upon whose entry and accompanying action completion the instance $a$ is removed from the Field of Sense ($\mathcal{F}_{n+1}(A) = \mathcal{F}_n(A) \setminus \{a\}$).

*(Note: Static conceptual classes that undergo no state transitions throughout their lifecycle are uniformly treated as trivial state models possessing a single active state $\Sigma_A = \Sigma_A^{\mathrm{active}} = \{\star\}$.)*

**Proposition 2.1 (Universal Instance State Machines and Causal Coproduct Exclusivity)**
Every instance $a \in \mathcal{F}_n(A)$ manifesting in a Field of Sense from conceptual class $A \in \mathcal{K}$ maintains its own independent instance state machine templated by $M_A$. Dual to `Is-a` relationships in Paper 1—which enforce spatial coproduct exclusivity ($S \cong \coprod C_i$)—at any local causal stage, instance $a$ cannot split across multiple states, occupying strictly one current state $\sigma(a) \in \Sigma_A^{\mathrm{active}}$. Moreover, an entity instantiated via a creation event $e \in \mathcal{E}_A^{\mathrm{create}}$ enters an initial state $s_0 \in \Sigma_A$; if $s_0 \in \Sigma_A^{\mathrm{final}}$, it terminates immediately upon completing its creation action (modeling transient event instances).

---

### 2.3 Algebraic Structure of State Transition Tables (STT): `Ignore` and Singularities (`Can't Happen`)
The behavior upon event arrival in every state is exhaustively specified by the state transition function (State Transition Table, STT).

**Definition 2.3 (State Transition Function and Category-Theoretic Definition of `Ignore` and `Can't Happen`)**
The state transition function $\delta_A$ of conceptual class $A \in \mathcal{K}$ consists of creation transitions $\delta_A^{\mathrm{create}} : \mathcal{E}_A^{\mathrm{create}} \to \Sigma_A \sqcup \{\mathrm{Can't\ Happen}\}$ and instance transitions:
$$\delta_A : \Sigma_A^{\mathrm{active}} \times \mathcal{E}_A^{\mathrm{inst}} \longrightarrow \Sigma_A \sqcup \{\mathrm{Ignore},\; \mathrm{Can't\ Happen}\}$$
In addition to standard state transitions $s \to s' \in \Sigma_A$, two special outcomes are rigorously defined in algebraic and topos-theoretic terms:
1. **`Ignore` (Event Ignored = Identity Morphism $\mathrm{id}$):** When event $e$ arrives at instance $a$ in state $s$, no state change or action execution occurs, leaving the entire Field of Sense unchanged. Category-theoretically, this maps to the **identity morphism ($\mathrm{id}_{\mathcal{F}}$)** on the state space.
2. **`Can't Happen` (Impossible Transition = Collapse to Initial Object $0$ / Singularity):** Expresses a structural prohibition stating that event $e$ cannot logically arrive at instance $a$ while in state $s$. Category-theoretically—in exact analogy with "nonsense" and division by zero or out-of-bounds operations in Paper 1—this is defined as a **collapse morphism into the initial object $0$ (empty space / contradiction)** of the internal topos logic.

**Remark 2.1 (Legitimate Inclusion of Singularities and Breakdown Boundaries in Real-World Models)**
Crucially for any theory describing the real world, **models containing internal singularities such as `Can't Happen` transitions or division by zero (morphisms into the initial object $0$) must be admitted as valid model specifications**. In real-world business and social domains, due to the cognitive finitude of modelers, countless operational models run in production while harboring latent structural defects (singularities) that simply have not yet been triggered, but will cause organizational or system breakdown the moment the fatal event occurs. Likewise, in physical Fields of Sense, reaching the domain limit of a state equation (a singularity) manifests as the critical boundary of a **phase transition**, where the current schema category collapses and the system transitions into a distinct Field of Sense governed by a new schema. Admitting singularities (morphisms into $0$) as legitimate components enables this framework to capture the real world—including breakdowns and phase transitions—rather than an idealized closed toy system.

---

### 2.4 Global State Updates via Moore Normal Form Actions and Isomorphism with Local Inertial Frames
Once the arrival of event $e$ determines the target state $s' \in \Sigma_A$ for instance $a$, the data-flow action model $\mathcal{A}_{s'}$ (formalized in Section 3) attached to state $s'$ is invoked.

**Definition 2.4 (Global Field-of-Sense Updates via Moore Normal Form Actions)**
The action $\mathcal{A}_{s'}$ accompanying a state transition $s \xrightarrow{e(\mathbf{d})} s'$ receives the event's supplemental data $\mathbf{d} \in \prod_{j=1}^m \mathcal{F}_n(T_j)$ as its initial input data-flow wires and acts not merely as a local mutation of instance $a$'s internal variables, but as an **atomic morphism updating the entire instance functor $\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C})$ of the Field of Sense to the next state $\mathcal{F}_{n+1} \in \mathrm{Valid}(\mathcal{C})$**:
$$\llbracket \mathcal{A}_{s'} \rrbracket : \mathrm{Valid}(\mathcal{C}) \times \prod_{j=1}^m \mathcal{F}_n(T_j) \longrightarrow \mathrm{Valid}(\mathcal{C})$$
(For events carrying no supplemental data, $\prod_{j=1}^m \mathcal{F}_n(T_j) \cong \mathbf{1}$, reducing to $\llbracket \mathcal{A}_{s'} \rrbracket : \mathrm{Valid}(\mathcal{C}) \to \mathrm{Valid}(\mathcal{C})$.) Completion of $\mathcal{A}_{s'}$ establishes the global state $\mathcal{F}_{n+1}$ and simultaneously commits instance $a$'s new state as $s'$ (removing $a$ from $\mathcal{F}_{n+1}(A)$ if $s' \in \Sigma_A^{\mathrm{final}}$).

* **Remark 2.2 (Contrast with OOP Encapsulation and Isomorphism between Moore and Mealy Forms):** To practitioners accustomed to object-oriented programming (OOP), having an action update the entire Field of Sense rather than remaining encapsulated inside a single instance may initially appear unusual. Under a relation-based ontology (Paper 0 and Paper 1), however, invariants such as multiplicities and referential integrity are always defined globally across the entire Field of Sense, making atomic global updates a structural necessity. Moreover, even if an alternative dynamic formalism is chosen—such as Mealy machines attaching actions to transition arrows—partitioning the state space via coproducts yields a **categorical equivalence (isomorphism) with the Moore normal form** adopted here, where actions are bound to target states (Section 5, Theorem 5.3).

Furthermore, the causal structure governing event transmission across concurrently operating instance state machines is geometrically isomorphic to **Local Inertial Frames** in relativistic physics.

**Proposition 2.2 (Isomorphism with Local Inertial Frames and Relativistic Causal Structure)**
The ensemble of concurrent instance state machines within a Field of Sense is isomorphic to local inertial frames in relativistic physics in three respects:
1. **State Transitions as Proper Time:** Rather than a single global absolute clock, the chain of steps in which events—including timer events ($e_{\mathrm{time}}$)—arrive at and are processed by an individual instance $a$ defines that entity's own local time axis (proper time $\tau_a$).
2. **Preservation of Local Causality (Self-Event Priority):** Among events generated during the execution of action $\mathcal{A}_{s'}$, events addressed to the executing instance itself (Self-Events) are always processed prior to external events addressed to other instances (Self-Event Priority Axiom), preserving local causality along each entity's worldline.
3. **Spacelike Separation and Commutativity:** State transitions of independent instances that exchange no events are spacelike-separated; regardless of their relative execution order, the symmetry isomorphism (parallel composition $\otimes$) of the symmetric monoidal category guarantees an identical global outcome.

---

## 3. Data-Flow Action Models, Formal Textual Syntax, and the Symmetric Monoidal Category $\mathcal{DF}$

### 3.1 Four Scopes of Action Models and the Templated Nature of Primitive Processes
Section 2 established that actions accompanying state transitions update the global instance functor $\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C})$ of a Field of Sense to $\mathcal{F}_{n+1}$. Within this framework, a data-flow action model (a composition of primitive process components and data-flow wires) is formalized not as an imperative sequence of commands ("Doing"), but as side-effect-free **equational logic ("Being")** governed by linear-logic resource flow \cite{girard1987}.

Based on spatial scope and encapsulation rules, action models may be specified in strictly **four domains**:
1. **Entry Action:** Bound to a target state in a state model; transforms the global state of the Field of Sense ($\mathcal{F}_n \to \mathcal{F}_{n+1}$) via instance creation/deletion, property updates, and link reconfiguration.
2. **Mathematical Property:** Bound to a derived attribute of a conceptual class; evaluates automatically upon reference to return a value computed from relationship topology or cardinality without side effects ($\mathcal{F}_n(A) \to \mathcal{F}_n(T)$). Within this derivation flow, **inputs are strictly restricted to the current global state of the Field of Sense ($\mathcal{F}_n$ queries/traversals) and outputs from external entity functions** (state-mutating operations and event generation are syntactically and semantically prohibited), and **the output necessarily closes via equational binding to that specific attribute on `SELF` (Component ⑮(b) below)**.
3. **Class Function:** A domain-internal pure computation helper bound to a conceptual class sort (direct invocation from external domains is prohibited). Within this flow, **inputs are strictly restricted to explicitly passed input parameter wires ($\bigotimes_{i=1}^p T_{\mathrm{in}, i}$), the invariant schema structure of the Conceptual Information Model (such as type bounds and enumeration lattices), and outputs from external entity functions**. Reading or mutating the current instance state ($\mathcal{F}_n$) and generating events are strictly prohibited, and the output necessarily closes via a typed `return` wire (Component ⑮(a) below).
4. **Domain Function:** Bound to the formal interface boundary of a Field of Sense; serves as the public port interacting with Bridges connecting distinct Fields of Sense (Paper 0 and Paper 3) or external simulators (recursive internal calls from within the same domain are prohibited).

Crucially, every primitive process component (bubble) placed within a data flow is not generic program code; rather, it is a **unique function symbol (morphism) that automatically emerges within that Field of Sense the moment its Conceptual Information Model and State Model schemas are fixed**. Every component fires if and only if 100% of its required input resources are present on its incoming wires as a linear-logic tensor product ($\otimes$).

| Action Model Scope | Input Data-Flow Sources | Reading Instance State $\mathcal{F}_n$ | Mutating State $\mathcal{F}_n$ / Event Generation | Output Closure |
| :--- | :--- | :--- | :--- | :--- |
| **1. Entry Action** | Event Supplemental Data + State $\mathcal{F}_n$ + $\mathcal{EE}$ | **Allowed** (Read / Select) | **Allowed** (Global update $\mathcal{F}_n \to \mathcal{F}_{n+1}$) | Committed global state $\mathcal{F}_{n+1}$ (no return value) |
| **2. Mathematical Property** | Current global state $\mathcal{F}_n$ + $\mathcal{EE}$ (no arguments) | **Allowed** (Read / Select) | **Prohibited** (Zero side effects) | Equational assignment to `SELF`'s attribute |
| **3. Class Function** | Input parameters (data types) + **CIM schema structure (form)** + $\mathcal{EE}$ | **Prohibited** (No instance state) | **Prohibited** (Pure computation only) | Typed function `return` wire |
| **4. Domain Function** | Boundary input parameters (static types) + State $\mathcal{F}_n$ + $\mathcal{EE}$ | **Allowed** (Read / Select) | **Allowed** (Global updates / event generation) | Boundary output wires (projection of state intension) |

---

### 3.2 Exhaustive Catalog of Primitive Process Components (①–⑯) and New OAL Syntax
Grounded in the primitives of the Conceptual Information Model (Paper 1) and State Models (Section 2), the building blocks of data-flow action models are uniquely and exhaustively determined as **16 orthogonal geometric operators (morphisms)**, expressed textually via **New OAL** (an equational formalization referencing BridgePoint xtUML's Object Action Language \cite{mellor2002,xtumlorg}):

#### ① Create Object Instance
* **I/O & Syntax:** Takes a conceptual class keyletter $A \in \mathcal{K}$ and optional initial property values ($v_i \in \mathcal{F}(T_i)$), outputting a newly instantiated reference $\mathrm{Ref}(A)$ (`CREATE INSTANCE uniqueRef OF ClassKL [PropA: valueA, ...];`).
* **Category-Theoretic Form:** A pushout from the initial object $0$ producing a provisional functor $\mathcal{F}'(A) = \mathcal{F}(A) \sqcup \{a_{\mathrm{new}}\}$, simultaneously fixing $\mathcal{F}'(\mathrm{attr}_i)(a_{\mathrm{new}}) = v_i$ (or topos default values) and enforcing injectivity of the persistent identifier $\mathcal{F}'(\alpha_I) : \mathcal{F}'(A) \hookrightarrow \prod_{i \in I} \mathcal{F}'(T_i)$ (monomorphism).

#### ② Delete Object Instance
* **I/O & Syntax:** Takes a single instance reference $\mathrm{Ref}(A)$ and terminates into the terminal object $1$ (`DELETE INSTANCE uniqueRef;`).
* **Category-Theoretic Form:** A local copushout $\mathcal{F}'(A) = \mathcal{F}(A) \setminus \{a\}$ pushing all incident link morphisms of $a$ into empty space ($\mathcal{F}'(r)(a) = \emptyset$). Transient dangling links resulting immediately after deletion are permitted mid-action and checked globally upon state commitment.

#### ③ Read Property
* **I/O & Syntax:** Takes $\mathrm{Ref}(A)$ and an attribute morphism $\mathrm{attr} : A \to T$ ($T \in \mathcal{D}_{\mathrm{static}}$), outputting a single element of $\mathcal{F}(T)$ (`valueContainer = uniqueRef.PropA;`).
* **Category-Theoretic Form:** A state-preserving projection $\mathrm{read} : \mathcal{F}(A) \to \mathcal{F}(T)$ ($a \mapsto \mathcal{F}(\mathrm{attr})(a)$) whose sort compatibility is guaranteed functorially.

#### ④ Update Property / Assign
* **I/O & Syntax:** Takes $\mathrm{Ref}(A)$, $\mathrm{attr} : A \to T$, and $v_{\mathrm{new}} \in \mathcal{F}(T)$, terminating into $1$ (`ASSIGN uniqueRef.PropA = valueExpression;`). Direct assignment to referential properties ($\mathcal{D}_{\mathrm{REF}}$) is syntactically prohibited.
* **Category-Theoretic Form:** Via the state-update monad $\mathcal{T}_P$ \cite{moggi1991}, updates $\mathcal{F}'(\mathrm{attr})(a) = v_{\mathrm{new}}$. If $v_{\mathrm{new}}$ violates subobject boundaries $m : T_{\mathrm{sub}} \hookrightarrow T$ (range or enumeration bounds), a type guard immediately collapses the morphism into the initial object $0$.

#### ⑤ Relate
* **I/O & Syntax:** Takes two instance references $\mathrm{Ref}(A),\, \mathrm{Ref}(B)$ (plus $\mathrm{Ref}(R)$ for associative classes) and a relationship specification, terminating into $1$ (`relate a to b across R1.'phrase';` / `using assocInst;`).
* **Category-Theoretic Form:** Enforces topological constraints: (1) **Binary:** $\mathcal{F}'(r^{\rightarrow})(a) = b \iff \mathcal{F}'(r^{\leftarrow})(b) = a$; (2) **`Is-a`:** coproduct inclusion $\mathcal{F}'(\iota_i)(c) = s$; (3) **Associative:** span monicity $\mathcal{F}'(\langle p_A, p_B \rangle) : \mathcal{F}'(R) \hookrightarrow \mathcal{F}'(A) \times \mathcal{F}'(B)$. Sort mismatches or monicity violations collapse immediately into $0$; multiplicity constraints are verified upon state commitment.

#### ⑥ Unrelate
* **I/O & Syntax:** Takes $\mathrm{Ref}(A),\, \mathrm{Ref}(B)$ (and optionally $\mathrm{Ref}(R)$) and terminates into $1$ (`unrelate a from b across R1.'phrase';`).
* **Category-Theoretic Form:** Removes the link from the morphism graph ($b \notin \mathcal{F}'(r^{\rightarrow})(a) \iff a \notin \mathcal{F}'(r^{\leftarrow})(b)$), remaining strictly orthogonal to deleting the associative instance itself.

#### ⑦ Select From Instances Of
* **I/O & Syntax:** Takes class $A \in \mathcal{K}$ and a `WHERE` predicate, outputting $\mathrm{Ref}(A)$ (`ANY`) or an unordered set $\mathrm{Set}(A)$ (`MANY`) (`select any dest from ClassKL where condition;` / `select many destSet ...`).
* **Category-Theoretic Form:** Pullback along the characteristic predicate $\chi : \mathcal{F}(A) \to \Omega$ yielding $A_{\mathrm{sub}} = \{a \in \mathcal{F}(A) \mid \chi(a) = \mathrm{True}\}$. For `ANY`, if $A_{\mathrm{sub}} = \emptyset$, textual syntax holds `NULL`, whereas in data-flow geometry the output wire vanishes into $1$, cutting off downstream dependent computations.

#### ⑧ Select Related By
* **I/O & Syntax:** Takes a starting reference $\mathrm{Ref}(S)$ and a multi-hop phrased relationship path equipped with per-hop local `WHERE` filters (using keyword `TARGET`) and fixed-point modifiers (`flux` / `root` / `leaf`), outputting $\mathrm{Ref}(A)$ (`ONE` / `ANY`) or $\mathrm{Set}(A)$ (`MANY`).
* **Category-Theoretic Form:** A composite global pullback morphism
  $$\mathrm{navigate}_{\mathrm{multi}} = \mathcal{F}(r_n \ \text{restricted by} \ \chi_n) \circ \dots \circ \mathcal{F}(r_1 \ \text{restricted by} \ \chi_1)$$
  augmented by transitive-closure fixed-point/colimit operators: **`flux`** (maximal terminal element in forward traversal), **`root`** (minimal initial element in reverse traversal), and **`leaf`** (all terminal leaf nodes lacking outgoing child arrows as $\mathrm{Set}(A)$). For `ONE`, absence of a target violates multiplicity `1` and collapses immediately into $0$.

#### ⑨ Variable Assignment (Data-Flow Wire Creation)
* **I/O & Syntax:** Takes an evaluated resource of any admissible type ($\mathcal{D}_{\mathrm{static}}$, $\mathrm{Ref}(A)$, or $\mathrm{Set}(A)$) and binds it to a named solid data-flow wire (`assign varName = expr;`).
* **Category-Theoretic Form:** Rather than destructive memory mutation, binds a unique static single-assignment (SSA) identifier to a live data-flow wire. Any sort mismatch between left-hand and right-hand sides immediately collapses the morphism into $0$.

#### ⑩ Arithmetic Operation
* **I/O & Syntax:** Binary (`+`, `-`, `*`, `/`, `%`) or unary (`cardinality`, unary `-`) operators taking tensered input wires ($\otimes$) and outputting a single result wire.
* **Category-Theoretic Form:** (1) Mixed integer ($\mathbb{Z}$) and real ($\mathbb{R}$) operands promote via inclusion adjunction to $\mathbb{R}$. (2) **Division by zero** collapses immediately into $0$ via pullback failure, proving the action specification itself invalid. (3) Modulo (`%`) is restricted to $\mathbb{Z}$ and governed by Euclidean division $a = b \times q + r$ ($0 \le r \lt \lvert b \rvert$). (4) String concatenation (`+`) and affine time algebra ($\mathrm{DateTime} - \mathrm{DateTime} \to \mathrm{TimeSpan}$, $\mathrm{DateTime} \pm \mathrm{TimeSpan} \to \mathrm{DateTime}$, $\mathrm{TimeSpan} \pm \mathrm{TimeSpan} \to \mathrm{TimeSpan}$) map to external entity functions; invalid combinations (e.g., $\mathrm{DateTime} + \mathrm{DateTime}$) collapse immediately into $0$.

#### ⑪ Logical Evaluation
* **I/O & Syntax:** Same-sort comparisons (`==`, `!=`, `<`, `<=`, `>`, `>=`) or boolean algebra (`and`, `or`, `not`) outputting an element of the subobject classifier $\Omega = \{\mathrm{True}, \mathrm{False}\}$.
* **Category-Theoretic Form:** String lexicographical order and datetime chronological order map to external entity functions; boolean connectives evaluate via meet ($\wedge$), join ($\vee$), and complement ($\neg$) in $\Omega$. Cross-sort comparisons collapse immediately into $0$ on par with division by zero.

#### ⑫ Internal Logical Selection (`If / Else If / Else`)
* **I/O & Syntax:** Takes a boolean guard ($\Omega$) and incoming data wires $X$, routing through branch morphisms ($f, g, h$) into a merged target space $Y$.
* **Category-Theoretic Form:** Rather than imperative control jumps, partitions $X$ into an exclusive coproduct $X \to X_{\mathrm{cond0}} \amalg X_{\mathrm{cond1}} \amalg X_{\mathrm{else}}$ followed by the universal copairing morphism $[f, g, h] : X_{\mathrm{cond0}} \amalg X_{\mathrm{cond1}} \amalg X_{\mathrm{else}} \to Y$. Under linear-logic resource flow, unselected branches receive zero resource energy ($0$) and attenuate silently without firing side effects.

#### ⑬ Set-Wide Concurrent Evaluation (`For Each Loop`)
* **I/O & Syntax:** Takes an instance set $\mathrm{Set}(A)$ and an inner action morphism $f$, evaluating across all elements (`for each elem in setVar ... end for;`).
* **Category-Theoretic Form:** Rather than sequential index iteration, expands the current finite set $A_{\mathrm{set}} = \{a_1, \dots, a_n\}$ via dynamic colimit $X_{\mathrm{total}} \cong \coprod_{i=1}^n \mathrm{Ref}(a_i)$, spawning $n$ independent, simultaneously executing copies $\coprod_{i=1}^n f_i$. If $A_{\mathrm{set}} = \emptyset$ ($n=0$), total resource energy is $0$ and the block closes silently.

#### ⑭ Event Generation
* **I/O & Syntax:** Takes an event label, supplemental data tensor $\bigotimes T_{\mathrm{args}}$, and target ($\mathrm{Ref}(B)$, `SELF`, class keyletter `creator`, plus `TimeSpan` or `DateTime` for delayed events) (`generate ... to ... [delay ... | at ...];`).
* **Category-Theoretic Form:** Projects an event pulse onto the target instance's local causal poset queue $\mathcal{E}_b = \langle E_b, \le_b \rangle$. Targeting `creator` triggers Component ① (`CREATE`) on class $B$; delayed events (`delay` / `at`) materialize onto $\mathcal{E}_b$ via pullback upon reaching the boundary condition on $\mathcal{EE}_{\mathrm{Time}}$.

#### ⑮ Output Flow Termination and Equational Binding (`Return / Property Assignment`)
* **Category-Theoretic Form:** (a) Terminates class functions and domain functions by delivering the converged value to the declared output signature (`return expr;`), and (b) equationally binds a Mathematical Property upon reference via `SELF.[PropertyName] = expr;`.

#### ⑯ External Entity Function Execution
* **I/O & Syntax:** Maps a tensor product of declared static input types $\bigotimes_{i=1}^n T_{\mathrm{in}, i}$ to at most one static output type $T_{\mathrm{out}}$ or $1$ (`EE_KL::funcName(...);`).
* **Category-Theoretic Form:** An **opaque (black-box) symmetric monoidal morphism** $f_{\mathcal{EE}} : \bigotimes_{i=1}^n T_{\mathrm{in}, i} \to T_{\mathrm{out}}$ into an autonomous external universe. It cannot inspect or directly mutate the local instance functor $\mathcal{F}_n$ (state invariance), influencing the local domain solely through its output data-flow wire.

### 3.3 Standard External Entities (`STR`, `TIM`) and the Principle of Transient Evaluation and Two-Stage Consistency
Because strings and timestamps are ubiquitous across virtually all Fields of Sense, two standard external entities are built into the base action language:
1. **String External Entity (`STR`: $\mathcal{EE}_{\mathrm{String}}$):** Provides equality (`equal`, `not_equal`), lexicographical ordering (`compare`), concatenation (`concat`), substring extraction (`substring`), pattern search (`index_of`), replacement (`replace`), and length measurement (`length`) over the free monoid $\Sigma^*$.
2. **Datetime External Entity (`TIM`: $\mathcal{EE}_{\mathrm{Time}}$):** Provides affine time algebra (`duration`, `add_span`, `subtract_span`, `combine_span`) between time points (`DATETIME`) and duration vectors (`TIMESPAN`), chronological ordering (`compare`), and calendar synthesis/extraction (`create_datetime`, `get_year` through `get_microsecond`), where out-of-bounds calendar values collapse immediately into $0$ on par with division by zero.

**Axiom 3.1 (Orthogonal Independence, Evaluation of Transient States, and Two-Stage Consistency Verification)**
The 16 primitive process components defined above are mutually orthogonal, independent geometric operators containing no internal pre-validation logic. Execution of an entry action (or domain function) progresses as a **chain of provisional/transient instance functors ($\mathcal{F}_n \to \mathcal{F}' \to \mathcal{F}'' \to \cdots \to \mathcal{F}_{n+1}$)** governed globally by three topological rules:

1. **Reference to the Current Transient State Functor $\mathcal{F}'$:** Primitive process components that consume the state of the Field of Sense as input data flow (e.g., ③ `ReadAttr`, ⑦ `Select From Instances`, ⑧ `Select Related By`) evaluate not against a frozen initial snapshot $\mathcal{F}_n$, but against **the exact transient instance functor $\mathcal{F}'$ produced by preceding operations at the moment the component fires**. Consequently, mid-execution within an active transition's entry action, static constraints of the Conceptual Information Model (CIM) may be temporarily violated (such as transient dangling links or unsatisfied multiplicities immediately after `DELETE` or `UNRELATE`), and those transient values are directly observed and utilized.
2. **Immediate Type-Guard Collapse (Local Singularities):** Division by zero, out-of-bounds values on range-restricted types, cross-sort comparisons, missing targets on multiplicity-`1` traversals (`select one`), and duplicate span-monomorphism bindings on associative classes immediately render composition impossible, collapsing into the initial object $0$.
3. **Global Consistency at State Commitment:** Temporary CIM constraint violations in transient states $\mathcal{F}'$ are legitimately permitted mid-action; a transition commits validly if and only if the final functor upon action completion satisfies $\mathcal{F}_{n+1} \in \mathrm{Valid}(\mathcal{C})$ (as well as global requirement norms addressed in Paper 3).

**Remark 3.2 (Representability of Transient Inconsistencies, Resource Contention, and Deadlocks)**
Conventional software engineering methodologies attempt to hide intermediate inconsistencies and resource-contention deadlocks behind idealized transaction abstractions and encapsulation. In the real world—whether in human business processes or physical interactions—transient states in which structural constraints are temporarily broken, as well as resource contention leading to deadlocks, are commonplace. By explicitly admitting sequential evaluation over transient functors $\mathcal{F}'$ and collapse singularities ($0$), this formalism enables modelers to specify and analyze transient inconsistencies, resource contention, and deadlocks without concealment. Furthermore, because potential deadlocks and singularity paths are explicitly representable within the model, modelers can systematically identify those conditions and specify **sound, deadlock-free models within the exact same formalism** via state partitioning and arbitration aspects.

---

### 3.4 Homotopical Closure of the Symmetric Monoidal Category $\mathcal{DF}$ and Domain Functions
**Theorem 3.1 (Syntax–Semantics Isomorphism and Homotopical Symmetric Monoidal Closure)**
There exists a natural categorical equivalence (syntax–semantics isomorphism) between valid New OAL textual programs (quotiented by $\alpha$-equivalence and commutation of independent statements) and acyclic string diagrams (DAGs) formed by sequential composition ($\circ$) and linear-logic tensor products ($\otimes$) of the 16 primitive process components \cite{joyal1991,coecke2017}. By the Joyal–Street coherence theorem, any continuous deformation (isotopy/homotopy) preserving causal data dependencies belongs to the same equivalence class, and every action execution terminates in finitely many steps to commit a unique resulting state $\mathcal{F}_{n+1}$.

#### Proof

**Proof Strategy (Overview):**
We establish the syntax–semantics isomorphism between New OAL textual programs and acyclic string diagrams in $\mathcal{DF}$, as well as homotopical monoidal closure and finite-step termination, in four steps: (1) parsing well-typed New OAL statements into static single assignment (SSA) wiring diagrams over the 16 primitive process nodes, (2) showing that $\alpha$-equivalence and commutation of causally independent statements correspond to symmetric monoidal coherence and ambient isotopy (`ActionIso` / `evalMonoidal`), (3) constructing the inverse serialization via topological sorting of finite DAGs, and (4) bounding execution by the finite primitive node count (`nodeCount`) to guarantee termination and uniqueness of the resulting state $\mathcal{F}_{n+1}$.

1. **Translation from New OAL Syntax to Acyclic String Diagrams ($\mathcal{DF}$):**
   Every well-typed New OAL action block consists of a finite sequence of statements drawn from the 16 orthogonal primitive process components (Section 3.2, ①–⑯). Under SSA variable binding (Primitive ⑨), each variable identifier corresponds to a unique directed wire typed by $\mathcal{D}_{\mathrm{static}} \sqcup \{\mathrm{Ref}(A), \mathrm{Set}(A)\}$:
   - Sequential data dependencies (an output wire produced by node $P_1$ and consumed by $P_2$) map uniquely to categorical composition $P_2 \circ P_1$.
   - Independent statements sharing no read–write or transient-state dependencies commute via the natural symmetric braiding $\sigma_{X,Y} : X \otimes Y \xrightarrow{\sim} Y \otimes X$, mapping to parallel tensor products $P_1 \otimes P_2$.
   - Conditional branching (`If / Else If / Else`, Primitive ⑫) maps to coproduct decompositions and universal copairing morphisms $[f, g, h]$, while set iteration (`For Each`, Primitive ⑬) maps to finite indexed coproducts $\coprod_{i=1}^n f_i$ bounded by the cardinality of the current transient instance set $\mathcal{F}'(A)$.
   Because New OAL contains no `goto` or unbounded `while` loops—and iterative cycles are deferred to asynchronous self-events (Primitive ⑭)—every valid New OAL action compiles into a finite directed acyclic graph (DAG) morphism in $\mathcal{DF}$.

2. **Invariance under $\alpha$-Equivalence, Independent Commutation, and Planar/Spatial Isotopy:**
   Renaming bound SSA variables ($\alpha$-equivalence) preserves the underlying wire topology identically. Furthermore, swapping adjacent causally independent statements ($S_1 ; S_2 \sim S_2 ; S_1$) corresponds precisely to the bifunctorial interchange law $(f \otimes \mathrm{id}) \circ (\mathrm{id} \otimes g) = f \otimes g = (\mathrm{id} \otimes g) \circ (f \otimes \mathrm{id})$ in $\mathcal{DF}$. By the Joyal–Street Coherence Theorem for symmetric monoidal categories, any two string diagrams related by ambient isotopy—preserving wire connectivity, port types, and primitive labels—induce the exact same semantic state-transformation function $\llbracket D_1 \rrbracket = \llbracket D_2 \rrbracket$.

3. **Inverse Reconstruction from String Diagrams to Canonical Text:**
   Conversely, any well-typed finite acyclic string diagram in $\mathcal{DF}$ admits a topological ordering of its primitive nodes. Assigning fresh SSA variable identifiers to internal wires and serializing each node in topological order yields a valid New OAL script. Any two topological sorts of the same DAG differ solely by transpositions of causally independent adjacent nodes, which belong to the same quotient equivalence class of New OAL syntax. Hence, the syntactic category and $\mathcal{DF}$ are canonically equivalent.

4. **Finite-Step Termination and Uniqueness of Post-Transition State $\mathcal{F}_{n+1}$:**
   Let $N = \mathrm{nodeCount}(D) < \infty$ be the finite number of primitive process nodes in the acyclic diagram $D$. Because $D$ contains no directed cycles, topological evaluation processes each node at most once and necessarily terminates in at most $N$ atomic steps, deterministically producing a unique post-transition state functor $\mathcal{F}_{n+1} = \llbracket D \rrbracket(\mathcal{F}_n)$ (or collapsing into the initial object $0$ upon encountering a local type-guard violation). $\blacksquare$

**Definition 3.1 (Domain Functions as Boundary Composite Morphisms and Bridge Interfaces)**
The fourth scope of action models, a **Domain Function**, belongs to no specific state transition; rather, it is a boundary composite morphism constructed solely from the 16 primitive components under the DAG rules of $\mathcal{DF}$ whose external signature is closed entirely over static data types ($\mathcal{D}_{\mathrm{static}}$):
$$F_{\mathrm{dom}} : \bigotimes_{i=1}^p T_{\mathrm{in}, i} \longrightarrow \bigotimes_{j=1}^q T_{\mathrm{out}, j} \qquad (T_{\mathrm{in}, i},\, T_{\mathrm{out}, j} \in \mathcal{D}_{\mathrm{static}})$$
(Invocation-only ports with no input wires correspond to $p=0$, i.e., morphisms from the monoidal unit $I \to \bigotimes_{j=1}^q T_{\mathrm{out}, j}$, whereas state-updating ports returning no value correspond to $q=0$, i.e., morphisms $\bigotimes_{i=1}^p T_{\mathrm{in}, i} \to I$.) Fundamentally, a domain function is a pure bundle of input and output data-flow wires in a symmetric monoidal category, referred to conventionally as "input parameters" and "return values" when written in textual New OAL syntax. To preserve the autonomy and logical closure of each Field of Sense, coexisting Fields of Sense cannot directly manipulate one another's internal conceptual classes; instead, **public events** and **domain functions** serve as the sole formal connection ports for Bridges (Paper 0) and cross-domain Transformations (Paper 3).

**Remark 3.1 (Formal Characterization of Domain Function Outputs as the "Intension" of State)**
As established in Paper 0, the Universe contains no privileged "external space" overarching all Fields of Sense; multiple Fields of Sense coexist on an equal, flat footing. Accordingly, the output data flow ($\bigotimes_{j=1}^q T_{\mathrm{out}, j}$) of a domain function $F_{\mathrm{dom}}$ represents not the view of a transcendent external observer, but **the formal image obtained by projecting the current state $\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C})$ into static data-type space while forgetting internal conceptual classes and relational links—that is, the "Intension" of state formalized in Paper 0**. Because coexisting Fields of Sense cannot inspect one another's internal schemas, only these formal intensional projections (via domain functions and public events) act as bridge interfaces, and in accordance with Paper 0's epistemological limitation theorem, the full internal instance state cannot in general be uniquely inverted from these projected outputs alone.

---

## 4. Universal Execution Semantics and Boundary-Condition Aspects

### 4.1 Execution Semantics via Reference to Form ($\mathcal{C}_{\mathrm{FORM}}$) Independent of Domain Content
Paper 1 established the formal specification for static semantic structure (the Conceptual Information Model), and Sections 2 and 3 of the present paper established the formal specification for dynamic state evolution (State Models and Data-Flow Action Models). Yet no matter how rigorously static and dynamic models are specified, they remain inert unless accompanied by constraints governing how they behave—that is, under what causal order, priority rules, and boundary conditions they execute.

A foundational principle derived in this framework is that **Execution Semantics can be defined universally and uniquely upon the abstract structural form itself (Meta-Form) of the conceptual information model, state model, and action model, without inspecting the concrete domain semantics of any individual Field of Sense** (whether accounting, logistics, embedded control, or physical phenomena).

**Definition 4.1 (Form Category $\mathcal{C}_{\mathrm{FORM}}$ and the Four Axioms of Universal Execution Semantics)**
Let **the Form Category $\mathcal{C}_{\mathrm{FORM}}$** denote the canonical structural meta-form shared by every domain model $\mathcal{M} = (\mathcal{C}, \{M_A\}_{A \in \mathcal{K}}, \mathcal{DF})$—comprising conceptual classes, monic identifiers, four multiplicities, state transition tables, acyclic DAG actions, and proper-time event queues. **Universal Execution Semantics** independent of domain content is uniquely defined as a natural state-transition functor $\mathcal{E}_{\mathrm{exec}}$ over $\mathcal{C}_{\mathrm{FORM}}$ governed by four axioms:

1. **Axiom E-1 (Run-to-Completion Atomicity):** When a single event $e$ is dequeued from an instance $a \in \mathcal{F}_n(A)$'s proper-time queue to trigger transition $s \xrightarrow{e} s'$, the entire DAG evaluation of the entry action $\mathcal{A}_{s'}$ attached to target state $s'$ (together with any invoked mathematical properties or class functions) executes as an **indivisible atomic step** free from external interruption. Intermediate transient functors $\mathcal{F}'$ (such as dangling states immediately after `delete` or `unrelate`) are never externally committed; only the final functor $\mathcal{F}_{n+1}$ upon action completion is established as the valid next state.
2. **Axiom E-2 (Self-Event Priority: Preservation of Local Proper Time):** Among multiple events generated (`generate`) during the execution of entry action $\mathcal{A}_{s'}$, events addressed by instance $a$ **to itself (`to SELF`)** are always processed prior to external events addressed to other instances (`to uniqueRef` / `to creator`), ensuring that local causality along each individual entity's worldline is strictly preserved.
3. **Axiom E-3 (FIFO Ordering and Parallel Commutativity of Asynchronous Events):** External events transmitted between distinct instances strictly preserve emission order (FIFO partial order $\le_b$) along any path from a given sender instance to a given receiver instance. Conversely, event processing across independent instances exchanging no causal signals is spacelike-separated and invariant under any parallel or interleaved execution schedule via the symmetry isomorphism ($\otimes$) of $\mathcal{DF}$.
4. **Axiom E-4 (Pullback Coupling of Boundary-Condition Aspects):** Timer events supplied by external entity $\mathcal{EE}_{\mathrm{Time}}$ (timer expirations, periodic triggers) as well as non-functional execution constraints (synchronization, mutual exclusion locks, transaction boundaries, numerical precision) are applied orthogonally across the entire model form—without polluting first-class domain classes—via the **pullback (fiber product)** with an aspect category $\mathcal{V}$ over $\mathcal{C}_{\mathrm{FORM}}$:
   $$\mathcal{M}_{\mathrm{exec}} \equiv \mathcal{M} \times_{\mathcal{C}_{\mathrm{FORM}}} \mathcal{V}$$

**Theorem 4.1 (Universal Execution Semantics Theorem)**
For any domain model $\mathcal{M}$ conforming to the axioms of Paper 1 (quotient 2-category $\mathcal{C}$) and Sections 2–3 of the present paper, the execution semantics $\mathcal{E}_{\mathrm{exec}}$ defined by the four axioms of Definition 4.1 induces a **unique, deterministic state-transition system (up to parallel commutation equivalence) $\mathrm{Valid}(\mathcal{C}) \Rightarrow \mathrm{Valid}(\mathcal{C}) \sqcup \{0\}$ solely from the abstract model form**, without referencing domain-specific business rules or physical laws.

#### Proof

**Proof Strategy (Overview):**
We prove that the four axioms E-1 through E-4 defined over the Form Category $\mathcal{C}_{\mathrm{FORM}}$ induce a unique, domain-content-independent transition system $\mathrm{Valid}(\mathcal{C}) \Rightarrow \mathrm{Valid}(\mathcal{C}) \sqcup \{0\}$ via an orthogonal functorial decomposition into `(State, Event, Action)` spaces: (1) defining a functorial state projection $\pi_S : \mathrm{Valid}(\mathcal{C}) \to \mathcal{S}$, (2) formalizing the event bundle $\mathcal{E}$ and deterministic queue scheduling under Axioms E-2 and E-3, (3) establishing Moore-type orthogonality where actions depend solely on the target state $s'$, and (4) verifying commuting preservation squares and naturality under schema equivalences $\Phi : \mathcal{C}_1 \simeq \mathcal{C}_2$ together with aspectual pullbacks (Axiom E-4).

1. **Functorial Projection onto the Product State Space ($\pi_S : \mathrm{Valid}(\mathcal{C}) \to \mathcal{S}$):**
   Let $\mathcal{K}_{\mathrm{dyn}} \subseteq \mathcal{K}$ denote the set of conceptual classes equipped with state models. By Axiom S-1, every valid instance 2-functor $\mathcal{F} \in \mathrm{Valid}(\mathcal{C})$ induces a unique state assignment $\sigma_A : \mathcal{F}(A) \to \Sigma_A^{\mathrm{active}}$ for each $A \in \mathcal{K}_{\mathrm{dyn}}$. Defining the global lifecycle state space as the dependent product $\mathcal{S} \equiv \prod_{A \in \mathcal{K}_{\mathrm{dyn}}} (\mathcal{F}(A) \to \Sigma_A^{\mathrm{active}})$ yields a well-defined projection $\pi_S : \mathrm{Valid}(\mathcal{C}) \to \mathcal{S}$ that preserves identities and natural transformations (identifier-preserving bijections).

2. **Event Bundle Construction and Deterministic Queue Scheduling (Axioms E-2 & E-3):**
   The global event space forms the dependent sum bundle $\mathcal{E} \equiv \sum_{A \in \mathcal{K}_{\mathrm{dyn}}} (\mathcal{F}(A) \times \sum_{e \in \mathcal{E}_A} \mathrm{Payload}(A, e))$ (extended by creation triggers). By Axiom E-2 (Self-Event Priority), all self-directed events ($b = a$) generated during an entry action are strictly ordered ahead of pending external events in the local causal poset $\mathcal{E}_a$, preserving deterministic causal linearity along each entity's worldline. By Axiom E-3, FIFO order is preserved along every directed sender–receiver channel $(a \to b)$, while transitions on causally independent instances $a \neq b$ commute by the bifunctoriality of the symmetric monoidal tensor product $\otimes$:
   $$(\llbracket \mathcal{A}_{s'_a} \rrbracket \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \llbracket \mathcal{A}_{s'_b} \rrbracket) = \llbracket \mathcal{A}_{s'_a} \rrbracket \otimes \llbracket \mathcal{A}_{s'_b} \rrbracket = (\mathrm{id} \otimes \llbracket \mathcal{A}_{s'_b} \rrbracket) \circ (\llbracket \mathcal{A}_{s'_a} \rrbracket \otimes \mathrm{id}).$$
   Hence, all admissible parallel interleavings converge to the exact same state.

3. **Moore-Type Orthogonality of Actions and Atomic Step Well-Definedness (Axiom E-1):**
   Given $\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C})$ and a dequeued event $\varepsilon = (A, a, e, \mathbf{d})$, the state transition table $\delta_A$ uniquely determines either `Ignore` ($\mathrm{id}_{\mathcal{F}_n}$), `Can't Happen` ($0$), or a unique target state $s' \in \Sigma_A$. Because the model is in Moore normal form (Definition 2.4), the entry action $\mathcal{A}_{s'} = \alpha(s')$ depends solely on the target state $s'$ regardless of the prior state or triggering event, and by Theorem 3.1 its acyclic DAG terminates deterministically in finitely many steps as a single atomic unit (Axiom E-1).

4. **Functorial Preservation Laws, Naturality, and Aspectual Pullbacks (Axiom E-4):**
   The global transition kernel $\delta : \mathrm{Valid}(\mathcal{C}) \times \mathcal{E} \to \mathrm{Valid}(\mathcal{C}) \sqcup \{0\}$ and induced state transition $\tau : \mathcal{S} \times \mathcal{E} \to \mathcal{S} \sqcup \{0\}$ satisfy the commuting preservation squares $\pi_S(\delta(\mathcal{F}, \varepsilon)) = \tau(\pi_S(\mathcal{F}), \varepsilon)$ and $\mathrm{Act}(\delta, \mathcal{F}, \varepsilon) = \alpha(\tau(\pi_S(\mathcal{F}), \varepsilon))$ along every regular step. Moreover, any schema equivalence $\Phi : \mathcal{C}_1 \simeq \mathcal{C}_2$ induces natural equivalences $\Phi^* : \mathrm{Valid}(\mathcal{C}_1) \simeq \mathrm{Valid}(\mathcal{C}_2)$, $\Phi_{\mathcal{S}} : \mathcal{S}_1 \simeq \mathcal{S}_2$, and $\Phi_{\mathcal{E}} : \mathcal{E}_1 \simeq \mathcal{E}_2$ making the evolution diagram commute naturally, while Axiom E-4 composes external boundary aspects via fiber products $\mathcal{M}_{\mathrm{exec}} \equiv \mathcal{M} \times_{\mathcal{C}_{\mathrm{FORM}}} \mathcal{V}$. Because Axioms E-1–E-4 depend exclusively on the abstract form signatures in $\mathcal{C}_{\mathrm{FORM}}$ and never inspect domain-specific semantics, $\mathcal{E}_{\mathrm{exec}}$ induces a universal, deterministic transition system $\mathrm{Valid}(\mathcal{C}) \Rightarrow \mathrm{Valid}(\mathcal{C}) \sqcup \{0\}$. $\blacksquare$

---

### 4.2 Dynamic Preservation of Invariants and Collapse / Phase Transitions at Singularities
When a model evolves under Universal Execution Semantics $\mathcal{E}_{\mathrm{exec}}$, its execution trajectories partition strictly into "regular trajectories" that preserve all consistency constraints of $\mathcal{C}$ and "singular trajectories" that reach a collapse boundary ($0$).

**Definition 4.2 (Regular Trajectories and Singular Trajectories)**
For an event-driven execution sequence $\mathcal{F}_0 \xrightarrow{e_1} \mathcal{F}_1 \xrightarrow{e_2} \cdots \xrightarrow{e_n} \mathcal{F}_n$ starting from $\mathcal{F}_0 \in \mathrm{Valid}(\mathcal{C})$:
* **Regular Trajectory:** An execution path along which no `Can't Happen` transition, no immediate type-guard collapse (division by zero, subobject boundary violation, span monicity breach), and no global consistency violation at state commitment ever occurs.
* **Singular Trajectory:** An execution path that encounters any of the above prohibited conditions at some step $k$, collapsing the state functor into the initial object $0$ (empty space) of the internal topos logic.

**Theorem 4.2 (Dynamic Preservation of Invariants)**
Along any regular execution trajectory, if the pre-transition state $\mathcal{F}_n$ satisfies all axioms and constraints of the static schema category $\mathcal{C}$ ($\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C})$), then the post-transition state $\mathcal{F}_{n+1}$ committed after any event arrival and subsequent completion of entry action $\mathcal{A}_{s'}$ **necessarily preserves 100% of the static invariants of $\mathcal{C}$** (identifier injectivity, four multiplicities, referential commutativity, `Is-a` coproduct exclusivity, associative span monicity, and prohibition of diagonal self-loops):
$$\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C}) \quad \Longrightarrow \quad \mathcal{F}_{n+1} \in \mathrm{Valid}(\mathcal{C})$$

#### Proof

**Proof Strategy (Overview):**
We prove that if $\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C})$ and a transition step $s \xrightarrow{e(\mathbf{d})} s'$ belongs to a regular (non-singular) trajectory, then $\mathcal{F}_{n+1} \in \mathrm{Valid}(\mathcal{C})$. We establish this via the two-stage consistency architecture (Axiom 3.1) and Run-to-Completion atomicity (Axiom E-1): (1) local type guards immediately enforce identifier injectivity, subobject range bounds, span monicity, and irreflexivity on transient functors $\mathcal{F}'$, (2) destructive operations (`DELETE` and `UNRELATE`) are permitted to create temporary multiplicity or dangling-link deficits solely within the atomic transaction boundary, and (3) global pullback verification (`commitVerify`) at action completion certifies $\mathcal{F}_{n+1} \in \mathrm{Valid}(\mathcal{C})$ along every regular trajectory, inducing invariant conservation across all steps $n \in \mathbb{N}$.

1. **Immediate Local Invariant Preservation on Transient Functors ($\mathcal{F}'$):**
   Suppose $\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C})$. By Theorem 3.1, the entry action $\mathcal{A}_{s'}$ executes as a finite sequence of primitive operations yielding transient functors $\mathcal{F}_n = \mathcal{F}^{(0)} \to \mathcal{F}^{(1)} \to \dots \to \mathcal{F}^{(k)} = \mathcal{F}'$:
   - **Identifier Injectivity (`CREATE` ① & `ASSIGN` ④):** When Component ① instantiates a fresh element $a_{\mathrm{new}}$ or Component ④ updates a property value on $a_0$ with a fresh image $p_0$ ($\forall a \neq a_0,\, \alpha_I(a) \neq p_0$), the updated map $\mathrm{update}(\mathcal{F}^{(m)}(\alpha_I), a_0, p_0)$ preserves injectivity (Axiom C-1) and $\mathcal{D}_{\mathrm{UID}}$ uniqueness (Axiom C-1.5), collapsing immediately into $0$ upon any collision or subobject range violation ($m : T_{\mathrm{sub}} \hookrightarrow T$). Direct writes to $\mathcal{D}_{\mathrm{REF}}$ are syntactically barred.
   - **Irreflexivity and Span Monicity (`RELATE` ⑤):** When Component ⑤ links distinct individuals $x_0 \neq y_0$, irreflexivity ($\forall x,\, \neg R(x, x)$, Non-Degeneracy Axiom) is strictly preserved, while `Is-a` coproduct disjointness (Axiom C-3) and associative span monicity $\langle p_A, p_B \rangle : \mathcal{F}^{(m)}(R) \hookrightarrow \mathcal{F}^{(m)}(A) \times \mathcal{F}^{(m)}(B)$ (Axiom C-2) are enforced immediately by local type guards.
   - **State-Preserving Operations:** Read, query, algebraic, logical, and external-entity primitives (③, ⑦, ⑧, ⑩, ⑪, ⑯) leave $\mathcal{F}^{(m)}$ invariant.

2. **Isolation of Transient Violations within the Run-to-Completion Boundary (Axiom E-1):**
   Components ② (`DELETE`) and ⑥ (`UNRELATE`) remove carrier elements or link pairs, which may temporarily leave dangling references or unsatisfied lower-bound multiplicities (`1` or `1..*`) in intermediate transient functors $\mathcal{F}^{(m)}$. Under Axiom E-1 (Run-to-Completion) and Axiom 3.1(1)–(2), these intermediate states are strictly internal to the atomic transition step and never committed externally.

3. **Global Schema Verification at State Commitment and Inductive Trajectory Conservation:**
   Upon completion of the final primitive node in $\mathcal{A}_{s'}$, the commitment verification operator evaluates the full sheaf and pullback constraints of the quotient 2-category $\mathcal{C} \equiv CG/\mathcal{R}$ on the candidate functor $\widetilde{\mathcal{F}} = \mathcal{F}^{(k)}$:
   - Fiber cardinalities across all relationships satisfy their declared multiplicities (`1`, `0..1`, `1..*`, `*`);
   - All referential properties satisfy the commutative factorization $\widetilde{\mathcal{F}}(\beta_{B \to A}) = \widetilde{\mathcal{F}}(\alpha_I) \circ \widetilde{\mathcal{F}}(r)$ (Axiom C-4);
   - Instance state partitions $\widetilde{\mathcal{F}}(A) \cong \coprod_{s \in \Sigma_A^{\mathrm{active}}} \widetilde{\mathcal{F}}(s)$ remain mutually disjoint (Axiom S-1), with instances entering $\Sigma_A^{\mathrm{final}}$ cleanly excised.
   Any violation collapses $\widetilde{\mathcal{F}}$ into the initial object $0$. By Definition 4.2, a regular trajectory is precisely one that never collapses into $0$ at either local type guards or global commitment; hence $\mathcal{F}_{n+1} = \widetilde{\mathcal{F}} \in \mathrm{Valid}(\mathcal{C})$. By mathematical induction on $n \in \mathbb{N}$ starting from $\mathcal{F}_0 \in \mathrm{Valid}(\mathcal{C})$, every state $\mathcal{F}_n$ along any regular execution trajectory preserves 100% of the static invariants of $\mathcal{C}$. $\blacksquare$


**Corollary 4.1 (Unified Account of Business Breakdowns and Physical Phase Transitions at Singularities)**
Conversely, when an execution trajectory reaches a singularity (initial object $0$), this represents not a crash of an execution engine, but the **mathematical manifestation that the system has reached the critical boundary of the "constitution" (conditions of possibility) defined by $\mathcal{C}$ and its state model, beyond which that Field of Sense can no longer subsist without contradiction**:
* **Commercial and Organizational Domains:** When an operational business or software model harboring latent specification oversights (unhandled `Can't Happen` transitions, unguarded division by zero, or missing mandatory links) encounters the critical event sequence, its operational order loses consistency and suffers organizational or system breakdown.
* **Natural and Physical Domains:** In physical Fields of Sense, when state variables reach a singularity of their governing equations (critical temperature, critical pressure, or an event horizon), the description under schema category $\mathcal{C}_1$ collapses to $0$, and the system undergoes a **phase transition** into a distinct Field of Sense governed by a new schema category $\mathcal{C}_2$ (such as boiling from liquid to gas or transitioning to superconductivity).

---

## 5. Meta-Theorems of Dynamic Modeling, Discrete Representation of Continuous Dynamics, and Isomorphism with Physical Field Theories

Sections 2–4 formalized causal state transitions and dynamic behavior over a static schema category $\mathcal{C}$ in terms of typed events (including supplemental data), universal instance state machines, active/final states and singularities (`Can't Happen`), acyclic string diagrams (the symmetric monoidal category $\mathcal{DF}$) built from 16 primitive process components alongside formal New OAL textual syntax, boundary composite morphisms (**Domain Functions**), and Universal Execution Semantics defined over $\mathcal{C}_{\mathrm{FORM}}$.

In this section, I prove the four dynamic meta-theorems in exact symmetry with the static theorems of Paper 1 (**Dynamic Expressive Completeness, Constructive Existence and Homotopical Monoidal Closure, Dynamic Isomorphism, and Dynamic Asymptotic Convergence**), followed by the **Discrete Representation Theorem for Continuous Dynamics** and the **Isomorphism Theorem with Physical Field Theories**.

---

### 5.1 Dynamic Expressive Completeness Theorem
**Theorem 5.1 (Expressive Completeness of the Dynamic Modeling Formalism)**
Any computable (Turing-complete) and causal state-transition system defined over the valid state space $\mathrm{Valid}(\mathcal{C})$ of a static schema category $\mathcal{C}$ is adequately representable using solely the minimal primitives of this framework—namely: (1) finite state machines (STTs) bound to conceptual classes, (2) creation, instance, and timer events typed by $\mathcal{D}_{\mathrm{static}}$ (with supplemental data), (3) acyclic string diagrams (in $\mathcal{DF}$) composed of the 16 primitive process components, and (4) Universal Execution Semantics.

#### Proof

**Proof Strategy (Overview):**
By the Church–Turing thesis, every computable causal state-transition system can be simulated by a Minsky $k$-register machine (which itself reduces to a 2-counter machine with `INC` and `DECJZ` instructions). We construct a faithful step-by-step bisimulation of an arbitrary Minsky machine using strictly our minimal primitives: (1) representing unbounded register counters via Peano linked chains of conceptual class instances (`CREATE` ①, `DELETE` ②, `RELATE` ⑤, `UNRELATE` ⑥), (2) encoding finite control states and zero-tests via Moore state machines (Definition 2.2), cardinality queries (⑦, ⑩), and logical branching (⑪, ⑫), (3) realizing unbounded iteration via loop-free DAG actions emitting self-directed events (`generate ... to SELF` ⑭, Axiom E-2), and (4) capturing arbitrary causal and temporal triggers via our four event classes.

1. **Representation of Unbounded Register Memory via Conceptual Instances and Links:**
   Without relying on unbounded primitive arithmetic, each non-negative integer register $R_j$ ($j \in \{1, 2\}$) holding value $n_j \in \mathbb{N}$ is modeled as a Peano linked chain of $n_j$ instances of a conceptual class `Cell_j` connected along a `0..1` recursive successor relationship $r_{\mathrm{next}}$ (satisfying non-diagonality via distinct chain nodes).
   - **Increment (`INC`):** Executing Component ① (`CREATE INSTANCE`) and Component ⑤ (`RELATE`) prepends a new `Cell_j` node to the chain, increasing chain length from $n_j$ to $n_j + 1$.
   - **Decrement and Zero-Test (`DECJZ`):** Querying the head node via Component ⑦ (`Select From Instances Of`) or Component ⑧ (`Select Related By`) and testing emptiness via `cardinality` (Component ⑩) and `== 0` (Component ⑪) detects $n_j = 0$ (empty chain); if $n_j = m + 1 > 0$, Components ⑥ (`UNRELATE`) and ② (`DELETE INSTANCE`) excise the head node, reducing chain length to $m$.

2. **Finite Control Unit and Conditional Branching:**
   The finite instruction labels $\{q_0, q_1, \dots, q_m, q_{\mathrm{halt}}\}$ of the Minsky machine are encoded as the exclusive active states $\Sigma_{\mathrm{Ctrl}}^{\mathrm{active}}$ of a single `Controller` conceptual class (Definition 2.2, Axiom S-1). Within each state's entry action $\mathcal{A}_q$, conditional branching for `DECJZ` is executed by Component ⑫ (`If / Else`), routing execution cleanly without imperative jump constructs.

3. **Unbounded Iteration via Loop-Free DAGs and Self-Event Bisimulation (`minsky_bisimulation`):**
   Although every individual entry action $\mathcal{A}_q$ is a strictly finite acyclic DAG (Theorem 3.1), unbounded computation is achieved by concluding each non-halting action $\mathcal{A}_q$ with Component ⑭ (`generate step_done to SELF;`). By Axiom E-2 (Self-Event Priority), this self-event immediately triggers the next transition $q \to q'$ in the controller's state transition table until the halting state $q_{\mathrm{halt}}$ is entered (where no self-event is emitted). By induction on the execution step count $t \in \mathbb{N}$, the projection mapping chain lengths $(|\mathrm{chain}_1|, |\mathrm{chain}_2|)$ to register values $(r_1, r_2)$ commutes with every step of the Minsky machine:
   $$\pi_{\mathrm{Minsky}}\!\left(\mathrm{Step}_{\mathrm{CM}}^{[t]}(d_0)\right) = \mathrm{Step}_{\mathrm{Minsky}}^{[t]}\!\left(\pi_{\mathrm{Minsky}}(d_0)\right) \quad (\forall t \in \mathbb{N}).$$

4. **Completeness of Causal and Temporal Event Triggers:**
   Finally, all external, internal, delayed, and periodic temporal stimuli driving real-world dynamics are exhaustively spanned by the four event-trigger mechanisms of Definition 2.1 and Component ⑭: creation events ($\mathcal{E}_A^{\mathrm{create}}$), instance/self events ($\mathcal{E}_A^{\mathrm{inst}}$), delayed timer events (`delay` / `at`), and periodic timer events supplied by $\mathcal{EE}_{\mathrm{Time}}$. Thus, every computable and realistic causal state-transition system over $\mathrm{Valid}(\mathcal{C})$ is adequately representable using strictly the minimal primitives of this framework. $\blacksquare$


---

### 5.2 Dynamic Consistency and Homotopical Monoidal Closure Theorem
**Theorem 5.2 (Constructive Existence and Homotopical Monoidal Closure of Dynamic Models)**
For any dynamic model $\mathcal{M} = (\mathcal{C}, \{M_A\}, \mathcal{DF}, \mathcal{E}_{\mathrm{exec}})$ satisfying the axioms of Sections 2–4, there constructively exists a non-empty regular execution trajectory ($\mathcal{F}_0 \to \mathcal{F}_1 \to \cdots$ avoiding the initial object $0$) preserving all static schema invariants at every regular step ($\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C}) \implies \mathcal{F}_{n+1} \in \mathrm{Valid}(\mathcal{C})$). Moreover, the space of dynamic behaviors closes as a **homotopically closed symmetric monoidal category** under string-diagram isotopy and parallel commutation.

#### Proof

**Proof Strategy (Overview):**
We establish constructive existence and homotopical monoidal closure in four steps: (1) obtaining a non-trivial valid initial static functor $\mathcal{F}_0 \in \mathrm{Valid}(\mathcal{C})$ via Paper 1 (Theorem 5.2), (2) constructing an infinite regular execution trajectory $\mathcal{F}_0 \to \mathcal{F}_1 \to \cdots$ avoiding the initial object $0$ via identity (`Ignore`) or invariant-preserving transitions (Theorem 4.2), (3) verifying closure of multi-step trace composition under singularity avoidance, and (4) proving diamond confluence (Mazurkiewicz trace homotopy equivalence) under Axiom E-3 and symmetric monoidal coherence in $\mathcal{DF}$.

1. **Construction of a Non-Trivial Valid Initial State ($\mathcal{F}_0 \in \mathrm{Valid}(\mathcal{C})$):**
   By Paper 1 (Theorem 5.2), for any consistent static schema category $\mathcal{C} \equiv CG/\mathcal{R}$, there constructively exists at least one non-trivial structure-preserving 2-functor $\mathcal{F}_0 \in \mathrm{Valid}(\mathcal{C})$ with $\mathcal{F}_0(A) \neq \emptyset$ for every conceptual class $A \in \mathcal{K}$. For each instance $a \in \mathcal{F}_0(A)$, we assign an initial active state $\sigma_0(a) \in \Sigma_A^{\mathrm{active}}$ consistent with Axiom S-1.

2. **Existence of an Infinite Singularity-Free Regular Trajectory:**
   Equip each state model $M_A$ with transitions mapped either to `Ignore` (which acts as the identity morphism $\mathrm{id}_{\mathcal{F}_0}$ by Definition 2.3) or to self-transitions whose entry actions consist of the unit wire $\mathrm{id}_I$ in $\mathcal{DF}$ (or any local update satisfying the commitment pullback of Theorem 4.2). Because $\mathcal{F}_0 \in \mathrm{Valid}(\mathcal{C})$ and no singularity (`Can't Happen` or type-guard violation into $0$) is encountered at any step, iterating this transition generates a well-defined infinite regular execution trajectory $\mathcal{F}_0 \xrightarrow{e_0} \mathcal{F}_1 \xrightarrow{e_1} \cdots$ satisfying $\mathcal{F}_n \in \mathrm{Valid}(\mathcal{C})$ for all $n \in \mathbb{N}$.

3. **Closure of Multi-Step Trace Composition:**
   For any finite sequence of events $\mathbf{e} = [e_1, \dots, e_k]$, let $\mathrm{runTrace}(\mathcal{F}_0, \mathbf{e}) \in \mathrm{Valid}(\mathcal{C}) \sqcup \{0\}$ denote the sequential Kleisli composition of single-step transitions. Concatenation of event traces satisfies associativity
   $$\mathrm{runTrace}(\mathcal{F}_0, \mathbf{e}_1 \mathbin{+\!\!+} \mathbf{e}_2) = \mathrm{runTrace}\!\left(\mathrm{runTrace}(\mathcal{F}_0, \mathbf{e}_1),\, \mathbf{e}_2\right)$$
   (where $0$ acts as a strict absorbing element), ensuring that regular multi-step trajectories close under sequential composition.

4. **Diamond Confluence and Homotopical Symmetric Monoidal Closure:**
   Within each individual transition step, Theorem 3.1 and the Joyal–Street Coherence Theorem ensure that string diagrams in $\mathcal{DF}$ are closed under ambient isotopy. Across concurrent instances, whenever two events $e_1, e_2$ act on spacelike-separated instances with no causal interference, Axiom E-3 (Parallel Commutativity) guarantees that their sequential compositions commute:
   $$\mathrm{runTrace}(\mathcal{F}, [e_1, e_2]) = \mathrm{runTrace}(\mathcal{F}, [e_2, e_1]).$$
   Generating the minimal congruence relation $\sim_{\mathrm{hom}}$ (Mazurkiewicz trace homotopy equivalence) from adjacent swaps of independent events and sequential concatenation partitions execution traces into well-defined homotopy equivalence classes such that every homotopic pair $[\mathbf{e}_1] = [\mathbf{e}_2]$ converges to the exact same resulting state (or singularity outcome) from any initial state $\mathcal{F} \in \mathrm{Valid}(\mathcal{C})$. Thus, the dynamic behavior space forms a homotopically closed symmetric monoidal category. $\blacksquare$

---

### 5.3 Dynamic Isomorphism Theorem
**Definition 5.1 (Dynamic Adequacy and Observational Equivalence)**
Let $\mathcal{T}_{\mathcal{SYS}}$ denote the space of valid state-transition trajectories of a target Field of Sense $\mathcal{SYS}$. A dynamic model $\mathcal{M}$ **adequately represents** $\mathcal{SYS}$ if the space of regular trajectories (and singularity boundaries) generated under Universal Execution Semantics $\mathcal{E}_{\mathrm{exec}}$ stands in natural bijection with $\mathcal{T}_{\mathcal{SYS}}$, preserving the truth valuation of all meaningful propositions at every transition step.

**Theorem 5.3 (Dynamic Isomorphism Theorem: Uniqueness up to Monoidal Equivalence)**
Any two dynamic models $\mathcal{M}_1$ and $\mathcal{M}_2$ that adequately represent the same Field of Sense $\mathcal{SYS}$ are **categorically equivalent as symmetric monoidal state-transition systems ($\mathcal{M}_1 \simeq \mathcal{M}_2$)**, regardless of representational variations (e.g., Mealy transition actions vs. Moore normal form, state granularity, visual string diagrams vs. New OAL text syntax, or natural-language labels).

#### Proof

**Proof Strategy (Overview):**
When two dynamic models $\mathcal{M}_1$ and $\mathcal{M}_2$ adequately represent the same Field of Sense $\mathcal{SYS}$ (Definition 5.1), we prove $\mathcal{M}_1 \simeq \mathcal{M}_2$ in four steps: (1) deducing the categorical equivalence of their underlying static schema categories ($\mathcal{C}_1 \simeq \mathcal{C}_2$) and valid state spaces ($\mathrm{Valid}(\mathcal{C}_1) \simeq \mathrm{Valid}(\mathcal{C}_2)$) from Paper 1 (Theorem 5.3), (2) normalizing Mealy-style transition actions into Moore normal form via coproduct state splitting (`mealyToMoore` / `mealy_moore_bisimulation`), (3) normalizing visual string diagrams and New OAL textual representations via Theorem 3.1, and (4) establishing bisimulation and symmetric monoidal equivalence via minimal realization uniqueness.

1. **Equivalence of Underlying Static Schemas and Valid State Spaces:**
   Because both $\mathcal{M}_1$ and $\mathcal{M}_2$ are dynamically adequate for $\mathcal{SYS}$, their reachable static configurations and internal logical truth valuations coincide bijectively with those of $\mathcal{SYS}$. By Paper 1 (Theorem 5.3), their underlying static schema 2-categories are categorically equivalent ($\mathcal{C}_1 \simeq \mathcal{C}_2$), inducing a natural equivalence of valid state categories
   $$\Phi_{\mathrm{stat}} : \mathrm{Valid}(\mathcal{C}_1) \xrightarrow{\;\sim\;} \mathrm{Valid}(\mathcal{C}_2).$$

2. **Normalization of Mealy Transition Actions into Moore Normal Form (`mealy_moore_bisimulation`):**
   Suppose $\mathcal{M}_1$ specifies actions attached to transition arrows (Mealy form, $\lambda : \Sigma \times \mathcal{E} \to \mathcal{DF}$) whereas $\mathcal{M}_2$ attaches actions exclusively to target states (Moore normal form, Definition 2.4). Any Mealy machine $M_{\mathrm{Mealy}} = (\Sigma, \mathcal{E}, \delta, \lambda)$ is canonically normalized to an equivalent Moore machine over the coproduct state space
   $$\Sigma_{\mathrm{Moore}} \equiv \Sigma \sqcup (\Sigma \times \mathcal{DF})$$
   by splitting each target state $s'$ according to the incoming transition's action morphism $a = \lambda(s, e)$, defining transitions into $\mathrm{inr}(s', a)$ with entry action $\mathcal{A}_{\mathrm{inr}(s', a)} \equiv a$ (and mapping `Can't Happen` transitions identically to $0$). By structural induction on arbitrary input event traces $\mathbf{e} = [e_1, \dots, e_k]$, the normalized Moore machine produces the exact same sequence of action morphisms and post-transition states as the original Mealy machine for every initial state $s \in \Sigma$.

3. **Normalization of Syntactic and Diagrammatic Representations:**
   By Theorem 3.1 (Syntax–Semantics Isomorphism), any differences between visual string diagrams and New OAL textual scripts—as well as differences in natural-language labels or orderings of causally independent statements—normalize to identical morphisms in the symmetric monoidal category $\mathcal{DF}$.

4. **Symmetric Monoidal Equivalence via Bisimulation and Minimal Realization:**
   With both $\mathcal{M}_1$ and $\mathcal{M}_2$ normalized to Moore form over equivalent static schemas $\mathcal{C}_1 \simeq \mathcal{C}_2$, dynamic adequacy ensures that their reachable state-transition graphs are bisimilar up to parallel interchange: there exist natural equivalences on state spaces and event bundles commuting with $\Phi_{\mathrm{stat}}$, transition kernels, and action evaluations across all event traces. By the universal property of minimal realization for symmetric monoidal transition systems (Joyal–Street), $\Phi_{\mathrm{stat}}$ extends to a symmetric monoidal equivalence $\mathcal{M}_1 \simeq \mathcal{M}_2$. $\blacksquare$

---

### 5.4 Dynamic Asymptotic Convergence Theorem
**Theorem 5.4 (Asymptotic Convergence of Dynamics under Cognitive Finitude)**
Let $\mathcal{M}^*$ be the true dynamic model of a Field of Sense $\mathcal{SYS}$, and let $\mathcal{M}^{(0)} \to \mathcal{M}^{(1)} \to \cdots \to \mathcal{M}^{(n)} \to \cdots$ be a sequence of approximate dynamic models generated by a finite modeler via abductive refinement—specifically: (1) exclusive state partitioning (refining undifferentiated states in $\Sigma_A$ upon observing unexpected `Can't Happen` singularities, operational breakdowns, or deadlocks), and (2) decomposing monolithic conditional actions into pure functions, state-mutation DAGs, and arbitration aspects. Then spurious transitions and excess singularity regions contract monotonically, and in the inductive limit the sequence converges up to symmetric monoidal equivalence to the true model ($\varinjlim \mathcal{M}^{(n)} \simeq \mathcal{M}^*$).

#### Proof

**Proof Strategy (Overview):**
Let $\mathcal{M}^{(0)} \to \mathcal{M}^{(1)} \to \cdots \to \mathcal{M}^{(n)} \to \cdots$ be the sequence of approximate dynamic models constructed via iterative abduction upon observing unexpected `Can't Happen` singularities, race conditions, or deadlocks. We establish asymptotic convergence to $\mathcal{M}^*$ in four steps: (1) showing that exclusive state partitioning (`StateRefinement`) monotonically shrinks the set of admitted event traces (`refined_traces_subset_coarse`), pruning spurious bug trajectories, (2) applying arbitration boundary aspects to restore diamond confluence on concurrent event pairs, (3) proving exact convergence of the monotone behavioral sequence in the inductive limit ($\bigcap_{n \in \mathbb{N}} \mathcal{B}(\mathcal{M}^{(n)}) = \mathcal{B}(\mathcal{M}^*)$ and $\varinjlim \mathcal{M}^{(n)} \simeq \mathcal{M}^*$) via the Density Theorem, and (4) verifying practical soundness at any finite truncation stage $N$.

1. **Monotonic Contraction of Spurious Trajectories via Exclusive State Partitioning (`refined_traces_subset_coarse`):**
   At approximation stage $\mathcal{M}^{(n)}$, an undifferentiated coarse state $s \in \Sigma_A^{(n)}$ conflates distinct causal phases, permitting spurious transitions or unexpected collapses into the initial object $0$. Partitioning $s$ into mutually exclusive refined states $s \cong s_1 \amalg s_2$ (the causal dual of static subclassing $\mathcal{R}_{\mathrm{sub}}$ in Paper 1, Theorem 5.4) defines a state-refinement projection $\pi_n : \Sigma_A^{(n+1)} \to \Sigma_A^{(n)}$ such that every non-singular transition permitted in $\mathcal{M}^{(n+1)}$ projects onto a valid transition in $\mathcal{M}^{(n)}$. By induction on event trace length, the space of accepted singularity-free trajectories contracts monotonically:
   $$\mathcal{B}(\mathcal{M}^*) \subseteq \cdots \subseteq \mathcal{B}(\mathcal{M}^{(n+1)}) \subseteq \mathcal{B}(\mathcal{M}^{(n)}) \subseteq \cdots \subseteq \mathcal{B}(\mathcal{M}^{(0)}),$$
   progressively eliminating false execution paths while preserving all genuine trajectories of $\mathcal{M}^*$.

2. **Elimination of Race Conditions and Deadlocks via Arbitration Aspects:**
   When abductive analysis of observed resource contention or non-confluent interleavings identifies a race condition, pulling back an arbitration boundary-condition aspect $\mathcal{V}_{\mathrm{arb}}$ over $\mathcal{C}_{\mathrm{FORM}}$ (Axiom E-4) introduces mutual exclusion or queue serialization rules that restore diamond confluence across concurrent event pairs without altering the core domain logic.

3. **Convergence in the Inductive Limit via Separability and the Density Theorem:**
   Because the event alphabet, state space, and 16 primitive DAG generators of $\mathcal{M}^*$ are countably generated (Axiom of Separability), when iterative abductive refinement strictly separates every distinguishable causal fiber, every spurious trajectory outside $\mathcal{B}(\mathcal{M}^*)$ is ruled out at some finite stage $n \in \mathbb{N}$. Consequently, the intersection of admitted behavior spaces coincides identically with the true behavior space:
   $$\bigcap_{n=0}^{\infty} \mathcal{B}(\mathcal{M}^{(n)}) = \mathcal{B}(\mathcal{M}^*).$$
   Dually, viewing transition systems and action diagrams as presheaves over finite causal trace shapes, the categorical Density Theorem (Co-Yoneda Lemma) guarantees that every transition functor and morphism of $\mathcal{M}^*$ is recovered as the filtered colimit of its finite approximations, yielding symmetric monoidal equivalence $\varinjlim_{n \to \infty} \mathcal{M}^{(n)} \simeq \mathcal{M}^*$.

4. **Practical Soundness at Finite Truncation Stages:**
   If iterative refinement halts at any finite stage $N < \infty$, the containment $\mathcal{B}(\mathcal{M}^*) \subseteq \mathcal{B}(\mathcal{M}^{(N)})$ ensures that all genuine behaviors of the target Field of Sense remain faithfully represented, while every differentiated state partition and decomposed DAG module is already isomorphic to its counterpart in $\mathcal{M}^*$. $\blacksquare$


**Remark 5.1 (Faithful Simulation as Scientific Validation of Abductive Models)**
As argued in Paper 1 (Section 1.1), modeling by finite human minds proceeds through an interplay between **abduction** (hypothesizing underlying structural rules from observed intensions) and **deductive verification**. Because the integrated formalism of Conceptual Information Models, State Models, Data-Flow Action Models, and Universal Execution Semantics faithfully reproduces the behavioral dynamics of a Field of Sense—including transient inconsistencies, resource contention, and deadlocks—executing **meaningful simulations** under $\mathcal{E}_{\mathrm{exec}}$ serves as a rigorous, falsifiable scientific instrument to validate whether an abductively hypothesized model accurately captures the laws of the target domain.

---

### 5.5 Discrete Representation of Continuous Dynamics
In the physical world and many operational domains, continuous dynamics—such as object motion, temperature/pressure variations, or continuous asset valuations evolving smoothly along continuous time $t \in \mathbb{R}_{\ge 0}$ via differential equations or continuous flows—are routinely observed. By contrast, the present formalism of event-driven finite state machines and data flows is a discrete transition system. This raises the question of whether discrete state-transition models are merely coarse approximations or compromises when representing continuous reality. By applying projective limits ($\varprojlim$) and sheaf gluing conditions to the pullback of boundary-condition aspects introduced in Section 4 (Axiom E-4), I prove that discrete representations capture continuous dynamics without information loss (up to isomorphism).

**Theorem 5.5 (Discrete Representation Theorem: Sheaf and Projective Limit Isomorphism)**
Let $\Phi : T \times X \to X$ be a continuous-time dynamical system over $T = [0, \infty)$ on a topological space or manifold, and let $\{\mathcal{M}_{\varepsilon} \equiv \mathcal{M} \times_{\mathcal{C}_{\mathrm{FORM}}} \mathcal{V}_{\varepsilon}\}_{\varepsilon > 0}$ be a filtered projective system of discrete state-transition models parameterized by boundary-condition aspects $\mathcal{V}_{\varepsilon}$ specifying temporal step size $\Delta t = \varepsilon$ (via `TIM` timer events) and numerical precision. Then:
1. **Sheaf Gluing Condition:** Families of local discrete trajectories defined over open covers $\{U_i\}$ of $T$ glue uniquely into global trajectories whenever they agree on overlaps, forming a temporal sheaf $\mathcal{F}_{\mathrm{Sheaf}}$.
2. **Isomorphic Convergence in the Projective Limit:** In the projective limit as $\varepsilon \to 0$,
   $$\mathcal{M}_{\mathrm{cont}} \equiv \varprojlim_{\varepsilon \to 0} \left(\mathcal{M} \times_{\mathcal{C}_{\mathrm{FORM}}} \mathcal{V}_{\varepsilon}\right),$$
   the induced state-evolution system is categorically equivalent (topologically and structurally isomorphic) to the continuous dynamical system $\Phi$. Thus, continuous behavior requires no separate formalism and is rigorously encompassed as the limit structure of discrete event-driven state transitions and data flows.

#### Proof

**Proof Strategy (Overview):**
We equip the discrete transition system $\mathcal{M}$ with a filtered projective system of boundary-condition aspect categories $\{\mathcal{V}_{\varepsilon}\}_{\varepsilon > 0}$ parameterizing temporal step resolution $\Delta t = \varepsilon$ and numerical precision. We prove isomorphism with the continuous dynamical system $\Phi : T \times X \to X$ in four steps: (1) establishing the discrete semigroup composition law (`discrete_semigroup_iterate`) on uniform $\varepsilon$-lattices driven by $\mathcal{EE}_{\mathrm{Time}}$, (2) verifying sheaf separation (`sheaf_separation`) and unique sheaf gluing (`sheaf_gluing_unique`) across overlapping open covers $\{U_i\}$ of $T = [0, \infty)$, (3) constructing the filtered projective system (`ProjectiveSystem`) under dyadic refinements $\varepsilon_n = 2^{-n}$, and (4) proving a canonical bijection (`projective_limit_isomorphism`) between continuous trajectories and compatible threads in the projective limit $\varprojlim_{\varepsilon \to 0} (\mathcal{M} \times_{\mathcal{C}_{\mathrm{FORM}}} \mathcal{V}_{\varepsilon})$.

1. **Discrete Semigroup Evolution on $\varepsilon$-Lattices:**
   For a fixed resolution parameter $\varepsilon > 0$, pulling back the boundary-condition aspect $\mathcal{V}_{\varepsilon}$ over $\mathcal{C}_{\mathrm{FORM}}$ (Axiom E-4) binds periodic timer events from $\mathcal{EE}_{\mathrm{Time}}$ (`TIM`) at step interval $\Delta t = \varepsilon$. By Theorem 4.1, each discrete transition step induces a deterministic single-step evolution operator $F_{\varepsilon} : \mathrm{Valid}(\mathcal{C}_{\varepsilon}) \to \mathrm{Valid}(\mathcal{C}_{\varepsilon})$ satisfying the discrete semigroup iteration law $F_{\varepsilon}^{[k + m]}(x) = F_{\varepsilon}^{[k]}(F_{\varepsilon}^{[m]}(x))$ over the lattice $T_{\varepsilon} = \{k\varepsilon \mid k \in \mathbb{N}\} \subset [0, \infty)$.

2. **Verification of the Sheaf Gluing Condition (`sheaf_gluing_unique`):**
   Let $\{U_i\}_{i \in I}$ be any open cover of $T = [0, \infty)$, and let $\{\gamma_i : U_i \cap T_{\varepsilon} \to X\}_{i \in I}$ be a family of local valid trajectories agreeing on all pairwise overlaps $U_i \cap U_j \cap T_{\varepsilon}$ (boundary-value compatibility). Because $\{U_i\}$ covers $T$, any two global trajectories agreeing locally on every patch $U_i$ are identical everywhere (sheaf separation), and selecting any covering patch at each lattice instant $t \in T_{\varepsilon}$ uniquely glues the local sections into a single global trajectory $\gamma : T_{\varepsilon} \to X$ restricting to $\gamma_i$ on every $U_i \cap T_{\varepsilon}$. Thus, the assignment of valid discrete trajectories forms a temporal sheaf $\mathcal{F}_{\mathrm{Sheaf}}^{(\varepsilon)}$.

3. **Filtered Projective System under Dyadic Refinement:**
   Restricting to dyadic step sizes $\varepsilon_n = 2^{-n}$ ($n \in \mathbb{N}$), for every $n \le m$, coarse-graining projection functors $\pi_{m, n} : \mathcal{M}_{\varepsilon_m} \to \mathcal{M}_{\varepsilon_n}$ satisfy $\pi_{n, n} = \mathrm{id}$ and functorial transitivity $\pi_{n, m} \circ \pi_{l, m} = \pi_{l, n}$ ($n \le m \le l$). This defines a filtered projective system $\{\mathcal{M}_{\varepsilon_n}, \pi_{m,n}\}$ in $\mathbf{2\text{-}Cat}$, whose projective limit $\varprojlim_{n \to \infty} \mathcal{M}_{\varepsilon_n}$ consists of all compatible threads $(x_n)_{n \in \mathbb{N}}$ satisfying $\pi_{m, n}(x_m) = x_n$.

4. **Isomorphic Convergence in the Projective Limit ($\varepsilon \to 0$):**
   Under Lipschitz-continuous vector fields governing $\Phi : T \times X \to X$, the discrete Euler/Runge–Kutta step operators realized in $\mathcal{DF}$ converge uniformly on compact time intervals to the continuous integral curves of $\Phi$ as $n \to \infty$. Just as the real continuum $\mathbb{R}$ is the Cauchy/projective completion of dyadic rational grids, discretization and limit reconstruction form mutually inverse canonical equivalences between continuous solution trajectories of $\Phi$ and compatible threads in the projective limit:
   $$\mathcal{M}_{\mathrm{cont}} \equiv \varprojlim_{\varepsilon \to 0} \left(\mathcal{M} \times_{\mathcal{C}_{\mathrm{FORM}}} \mathcal{V}_{\varepsilon}\right) \simeq \Phi.$$
   Hence, continuous dynamics are represented without loss of information within the discrete formalism. $\blacksquare$


---

### 5.6 Isomorphism with Physical Field Theories
Finally, as the culmination of this paper, I prove that the complete conceptual modeling architecture established in Paper 1 and the present paper (Paper 2) is mathematically isomorphic to the formal structure of foundational physical theories (such as classical mechanics, electromagnetism, relativity, and quantum field theory, consisting of equations of motion and universal laws of time evolution).

**Definition 5.2 (Category-Theoretic Specification of Physical Field Theories $\mathcal{P}_{\mathrm{Phys}}$)**
The canonical mathematical specification $\mathcal{P}_{\mathrm{Phys}}$ of a physical field theory or dynamical system comprises five structural components:
1. **Configuration / Field Space ($\mathcal{Q}$):** Degrees of freedom, physical quantity domains, and spatial coupling structures governing entities (particles or fields).
2. **Phase Space & Singularities ($\mathcal{P}$):** Exclusive state classifications and critical singularity boundaries where governing equations break down or undergo phase transitions.
3. **Equations of Motion / Local Operators ($\mathcal{L}_{\mathrm{eq}}$):** Differential or algebraic operators (derived from a Hamiltonian or Lagrangian density) governing local state evolution.
4. **External Forces / Boundary Conditions / S-Matrix ($\mathcal{B}_{\mathrm{ext}}$):** Non-opaque boundary ports mediating energy or signal exchange with external environments or coupled fields.
5. **Universal Time-Evolution & Causality ($\mathcal{U}_{\mathrm{dyn}}$):** Universal dynamical principles applied to the formal structure itself independent of specific matter content (principle of least action, light-cone locality, and conservation laws).

**Theorem 5.6 (Isomorphism Theorem with Physical Field Theories)**
The complete conceptual modeling architecture for a single Field of Sense,
$$\mathfrak{M}_{\mathrm{CM}} \equiv \left(\mathcal{C},\; \{M_A\}_{A \in \mathcal{K}},\; \mathcal{DF},\; \{F_{\mathrm{dom}}, \mathcal{E}^{\mathrm{public}}\},\; \mathcal{E}_{\mathrm{exec}}\right),$$
is categorically equivalent (structurally isomorphic) to a physical theory specification $\mathcal{P}_{\mathrm{Phys}} = (\mathcal{Q}, \mathcal{P}, \mathcal{L}_{\mathrm{eq}}, \mathcal{B}_{\mathrm{ext}}, \mathcal{U}_{\mathrm{dyn}})$ under a natural structure-preserving correspondence:

| Conceptual Modeling Architecture $\mathfrak{M}_{\mathrm{CM}}$ (Papers 1 & 2) | Physical Field Theory $\mathcal{P}_{\mathrm{Phys}}$ | Mathematical & Ontological Isomorphism |
| :--- | :--- | :--- |
| **1. Conceptual Information Model** (Schema Category $\mathcal{C}$) | **Configuration / Field Space** ($\mathcal{Q}$) | Static geometry of admissible entities (classes), quantities (7 data types), and relations (spans) |
| **2. State Model** (STT & `Can't Happen`) | **Phase Space & Singularities** ($\mathcal{P}$) | Exclusive coproduct state partitions ($\Sigma_A$) and critical phase-transition/breakdown boundaries ($0$) |
| **3. Action Model** (DAGs & New OAL) | **Equations of Motion / Operators** ($\mathcal{L}_{\mathrm{eq}}$) | Deterministic local state-update operators $\mathcal{F}_n \to \mathcal{F}_{n+1}$ (isomorphic to differential equations in the continuous limit) |
| **4. Domain Functions & Public Events** | **External Forces / Boundary Conditions / S-Matrix** ($\mathcal{B}_{\mathrm{ext}}$) | Opaque boundary ports mediating interaction via static data types ($\mathcal{D}_{\mathrm{static}}$) |
| **5. Universal Execution Semantics** ($\mathcal{E}_{\mathrm{exec}}$ on $\mathcal{C}_{\mathrm{FORM}}$) | **Universal Time-Evolution & Causality** ($\mathcal{U}_{\mathrm{dyn}}$) | Domain-independent dynamical laws applied to form itself (proper time, local inertial frames, invariant conservation) |

#### Proof

**Proof Strategy (Overview):**
Combining Paper 1 (static schema category $\mathcal{C}$) with Theorems 4.1, 4.2, and 5.5 of the present paper, we construct a structure-preserving 5-tuple equivalence (`CMPhysicsIsomorphism`) between the conceptual modeling system $\mathfrak{M}_{\mathrm{CM}} = (\mathcal{C}, \{M_A\}, \mathcal{DF}, \{F_{\mathrm{dom}}, \mathcal{E}^{\mathrm{public}}\}, \mathcal{E}_{\mathrm{exec}})$ and a physical field theory specification $\mathcal{P}_{\mathrm{Phys}} = (\mathcal{Q}, \mathcal{P}, \mathcal{L}_{\mathrm{eq}}, \mathcal{B}_{\mathrm{ext}}, \mathcal{U}_{\mathrm{dyn}})$ (Definition 5.2): (1) mapping valid configurations to field spaces ($\Phi_1 : \mathrm{Valid}(\mathcal{C}) \simeq \mathcal{Q}$) via the projective limit $\varepsilon \to 0$, (2) identifying state-machine coproduct partitions and collapse singularities ($0$) with phase spaces and critical breakdown manifolds ($\Phi_2 : \mathcal{S} \simeq \mathcal{P}$), (3) equating acyclic data-flow operators in $\mathcal{DF}$ with local differential/algebraic equations of motion ($\Phi_3 : \mathcal{DF} \simeq \mathcal{L}_{\mathrm{eq}}$), (4) matching opaque domain functions and public events with external boundary ports and scattering interfaces ($\Phi_4 : \mathcal{B}_{\mathrm{CM}} \simeq \mathcal{B}_{\mathrm{ext}}$), and (5) proving single-step commuting squares (`cm_physics_boundary_step_comm`) and inductive trajectory isomorphism (`cm_physics_trajectory_isomorphism`) under $\mathcal{E}_{\mathrm{exec}} \simeq \mathcal{U}_{\mathrm{dyn}}$.

1. **Configuration Space Equivalence ($\Phi_1 : \mathrm{Valid}(\mathcal{C}) \simeq \mathcal{Q}$):**
   By Theorem 5.5, taking the projective limit $\varepsilon \to 0$ over temporal and numerical resolution aspects maps the discrete instance carrier sets $\mathcal{F}(A)$, scalar/vector attributes in $\mathcal{D}_{\mathrm{static}}$, and span relationships of $\mathcal{C}$ bijectively onto the field configurations, fiber bundles, and spatial coupling topologies of $\mathcal{Q}$.

2. **Phase Space and Critical Singularities ($\Phi_2 : \mathcal{S} \simeq \mathcal{P}$):**
   By Axiom S-1, the exclusive coproduct decomposition $\mathcal{F}(A) \cong \coprod_{s \in \Sigma_A^{\mathrm{active}}} \mathcal{F}(s)$ partitions the configuration space into disjoint operational phases, commuting with $\Phi_1$. Simultaneously, `Can't Happen` transitions and domain-boundary collapses into the initial object $0$ (Definition 2.3, Corollary 4.1) correspond bijectively to critical phase-transition manifolds and breakdown singularities where governing equations diverge in $\mathcal{P}$.

3. **Equations of Motion and Local Evolution Operators ($\Phi_3 : \mathcal{DF} \simeq \mathcal{L}_{\mathrm{eq}}$):**
   In the continuum limit $\Delta t = \varepsilon \to 0$, the atomic state update $\mathcal{F}_{t + \varepsilon} - \mathcal{F}_t = \llbracket \mathcal{A}_{s'} \rrbracket(\mathcal{F}_t) - \mathcal{F}_t$ induced by the acyclic data-flow morphisms of $\mathcal{DF}$ yields the local differential or algebraic evolution operator $\partial_t \mathcal{F} = \mathcal{L}_{\mathrm{eq}}(\mathcal{F})$.

4. **External Boundary Conditions and Opaque Scattering Interfaces ($\Phi_4 : \mathcal{B}_{\mathrm{CM}} \simeq \mathcal{B}_{\mathrm{ext}}$):**
   Domain functions $F_{\mathrm{dom}}$ and public events interact with external entities $\mathcal{EE}$ and adjacent Fields of Sense strictly via static data-type signatures ($\mathcal{D}_{\mathrm{static}}$) without exposing internal relational topology (Definition 3.1, Remark 3.1). This matches external source terms, boundary conditions, and scattering interfaces $\mathcal{B}_{\mathrm{ext}}$, commuting with local operator generation.

5. **Universal Time-Evolution Principle and Inductive Trajectory Isomorphism ($\mathcal{E}_{\mathrm{exec}} \simeq \mathcal{U}_{\mathrm{dyn}}$):**
   Just as foundational physical principles (least action, relativistic light-cone locality, and conservation laws $\mathcal{U}_{\mathrm{dyn}}$) apply universally to the mathematical form of fields independent of specific matter content, Universal Execution Semantics $\mathcal{E}_{\mathrm{exec}}$ is defined universally over $\mathcal{C}_{\mathrm{FORM}}$ (Theorem 4.1), enforcing proper-time causal ordering (Proposition 2.2) and exact invariant conservation (Theorem 4.2). Consequently, single-step boundary-driven evolution commutes strictly with $\Phi_1$–$\Phi_4$:
   $$\Phi_1\!\left(\mathrm{evolve}_{\mathrm{CM}}(F, \mathrm{localAct}(b))\right) = \mathrm{propagate}_{\mathrm{Phys}}\!\left(\Phi_1(F),\, \mathcal{L}_{\mathrm{eq}}(\Phi_4(b))\right).$$
   By structural induction over arbitrary sequences of boundary inputs $\mathbf{b} = [b_1, \dots, b_k]$, multi-step execution orbits—including exact singularity breakdown points ($0$)—correspond bijectively between $\mathfrak{M}_{\mathrm{CM}}$ and $\mathcal{P}_{\mathrm{Phys}}$. Hence $\mathfrak{M}_{\mathrm{CM}} \simeq \mathcal{P}_{\mathrm{Phys}}$. $\blacksquare$

**Corollary 5.1 (Unified Ontology of Information Systems and Physical Phenomena)**
Theorem 5.6 demonstrates that business and control models specified by human modelers and physical theories describing natural phenomena are not fundamentally disparate kinds of knowledge, but **the exact same mathematical structure evolving via universal execution semantics over forms inscribed on a Field of Sense**. This result bridges directly to cross-domain transformations and Green's function isomorphism (Paper 3) and the universal ontology of conceptual modeling encompassing the holographic principle (Paper 4).

---

## 6. Practical Implications and Conclusion

### 6.1 Mathematical Completion of Executable Modeling and Implications for Systems Engineering
The synthesis of static and dynamic modeling theories establishes decisive design principles for software engineering and systems architecture:

1. **Elevation to "Directly Executable Mathematical Models":** By equipping Conceptual Information Models and State Transition Tables with acyclic string diagrams of primitive process components and Universal Execution Semantics $\mathcal{E}_{\mathrm{exec}}$, models become complete, unambiguous, directly executable mathematical systems.
2. **Liberation from "Control Spaghetti":** Separating macro-level causal control into asynchronous event-driven instance state machines and confining intra-transition computations to acyclic DAG string diagrams structurally eliminates infinite action loops and state inconsistencies.
3. **Geometric Visualization of Bugs and Breakdowns:** Explicitly locating `Can't Happen` transitions, division by zero, and boundary violations as collapse points into the initial object $0$ (singularities) enables static topological verification at the model specification stage, including the **rigorous verification of code generated by generative AI**.

---

### 6.2 Conclusion and Outlook toward Paper 3 and Paper 4
Grounded in the static schema category from Paper 1, this paper formalizes causal state transitions and dynamic behavior within a single Field of Sense, proving four foundational results:

1. **Universal Execution Semantics and Homotopical Monoidal Closure:** Execution semantics are defined universally upon the conceptual model, forming a homotopically closed symmetric monoidal category $\mathcal{DF}$ that preserves static invariants.
2. **Four Dynamic Meta-Theorems:** The formalism achieves dynamic expressive completeness, dynamic isomorphism across representations, and dynamic asymptotic convergence.
3. **Discrete Representation of Continuous Dynamics:** Projective limits and sheaf gluing conditions capture smooth continuous physical and operational dynamics via discrete event-driven transitions without information loss.
4. **Structural Isomorphism with Physical Field Theories:** The integrated modeling architecture is mathematically isomorphic to the formal structure of foundational physical theories.

Looking ahead, **Paper 3** will expand this to multi-field interactions and structural transformations (modeled via Green's function propagators), while **Paper 4** will synthesize the series to demonstrate that conceptual modeling provides a universal ontological and mathematical formalism for the world itself, encompassing the Holographic Principle as an isomorphic special case (*Ordo Forma Est*).

---

## References

1. **Ota, H. (2026).** *Relation-Based Ontology and a Category-Theoretic Formalization of Fields of Sense: Structural Collapse via Linguistic Polysemy and Phenomena as the Intension of a Universe* (Version 1.0.1). Zenodo. https://doi.org
2. **Ota, H. (2026).** *Category-Theoretic Foundations of Conceptual Information Modeling: Rigorous Schema Representation, Isomorphism, and Asymptotic Refinement under Cognitive Finitude* (Version 1.0.0). Zenodo. https://doi.org
3. **Mac Lane, S. (1998).** *Categories for the Working Mathematician* (2nd ed.). Springer.
4. **Joyal, A., & Street, R. (1991).** *The Geometry of Tensor Calculus, I*. Advances in Mathematics, 88(1), 55–112.
5. **Coecke, B., & Kissinger, A. (2017).** *Picturing Quantum Processes: A First Course in Quantum Theory and Diagrammatic Reasoning*. Cambridge University Press.
6. **Lawvere, F. W. (1963).** *Functorial Semantics of Algebraic Theories*. Proceedings of the National Academy of Sciences of the United States of America, 50(5), 869–872.
7. **Mac Lane, S., & Moerdijk, I. (1992).** *Sheaves in Geometry and Logic: A First Introduction to Topos Theory*. Springer.
8. **Girard, J.-Y. (1987).** *Linear Logic*. Theoretical Computer Science, 50(1), 1–101.
9. **Moggi, E. (1991).** *Notions of Computation and Monads*. Information and Computation, 93(1), 55–92.
10. **Shlaer, S., & Mellor, S. J. (1992).** *Object Lifecycles: Modeling the World in States*. Yourdon Press.
11. **Mellor, S. J., & Balcer, M. J. (2002).** *Executable UML: A Foundation for Model-Driven Architecture*. Addison-Wesley.
12. **Milner, R. (1989).** *Communication and Concurrency*. Prentice Hall.
13. **Peirce, C. S. (1903/1998).** *Pragmatism as the Logic of Abduction*. In *The Essential Peirce: Selected Philosophical Writings*, Vol. 2 (1893–1913), Indiana University Press.
14. **Gabriel, M. (2015).** *Fields of Sense: A New Realist Ontology*. Edinburgh University Press.
15. **xtUML Project / One Fact Inc.** *BridgePoint xtUML Object Action Language (OAL) Reference*. Open Source xtUML Project. Available at: https://xtuml.org
16. **Starr, L. (2001).** *Executable UML: How to Build Class Models*. Prentice Hall.
