# Proof transfers into four applied domains

Four groups of written proofs take a different sort of witness from earlier work and make it observable in a new model. Each result states the inputs it requires and the information it recovers.

| Domain | Transferred idea | Result |
| --- | --- | --- |
| Structural dynamics | Separate measurements by a known diagonal and recover a matrix witness from rank-one probes | A fixed tagged baseline and $n$ coordinated load experiments recover stiffness and viscous damping from full complex poles. The same count recovers undamped stiffness from squared frequencies. The proofs give polynomial error bounds under explicit precision conditions. |
| Closed queueing networks | Recover discrete data from higher moments, then separate collisions with a nested interpolation basis | For $N$ stations and $m$ customer classes, $mN$ exact throughput probes suffice and are necessary in the worst case when delay is known. They use the smallest worst-case population cap $N$. With unknown delay, $2mN$ probes suffice at the sharp cap $N+1$. |
| Thermal and electrical networks | Use calibrated perturbations to recover internal coordinates from a scalar resolvent | A single sensing port and static shunts attain the parameter-dimension measurement count, with known or unknown losses. Other protocols use a shared scalar command or two controlled configurations. |
| Robot calibration | Preserve a whole solution coset with a small stabilizer certificate | Four rigid motions always determine the shared centralizer, and four can be necessary. This yields an exact algorithm for maximum unlabelled hand–eye correspondence with outliers. Five pairs give the analogous support bound for two unknown transforms. |

- [Active modal tomography](Unusual.md)
- [Demand recovery in product-form queues](Queueing.md)
- [One-port identification of passive networks](PassiveSystems.md)
- [Exact unlabelled hand–eye calibration](Robotics.md)

The four manuscripts contain ten main theorem statements and refinements, with informal proofs. The queueing replay verifies exact rational examples. The modal and one-port analyses used numerical controls on simulated systems, and the robotics analysis checked the sharp example and finite algebraic cases. [Core.lean](Core.lean) and its [audit receipt](LeanAudit.json) cover the integer population budget inequality only.

The measurement models deliberately specify which controls are available. The modal protocol uses coordinated rank-one loads and all poles, including decay rates in the damped case. The queueing and calibration algorithms assume exact inputs. The passive protocols require calibrated access to shunts. The results establish the stated mathematical guarantees. Experimental readiness and publication priority remain open.
