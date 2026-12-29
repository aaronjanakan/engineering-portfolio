\# Expandable Airlock \& Tunnel System (UKSDC)



This is a mechanical design and SolidWorks CAD project originally made during the \*\*UK Space Design Competition (UKSDC)\*\* which was refined in a second iteration. The system provides a pressurized and deployable crew transfer tunnel capable of a \*\*5:1 expansion ratio\*\* (\~600mm collapsed to 3000mm deployed) while maintaining a completely flat floor surface



A mechanical design and SolidWorks CAD project originally conceived for the \*\*UK Space Design Competition (UKSDC)\*\* and refined through a second engineering iteration. The system provides a pressurized, deployable crew transfer tunnel capable of a \*\*5:1 expansion ratio\*\* (`600 mm` stowed to `3000 mm` deployed) while maintaining a completely flush walking/equipment floor surface.



\---



\## Visual Overview: Iteration 01 vs. Iteration 02



| \*\*Iteration 01: Scissor-Trestle Concept\*\* | \*\*Iteration 02: Flush-Top Telescopic Rail System\*\* |

| :---: | :---: |

| !\[Iteration 01 Airlock](iteration-01/full\_airlock/renders/top\_right\_render.png) | !\[Iteration 02 Airlock](iteration-02/full\_airlock/renders/top\_right.png) |

| \*Initial competition concept using a folding scissor-trestle subfloor.\* | \*Redesigned 6-stage nested telescopic floor integrated directly into the structural ribs.\* |



\---



\## Engineering Evolution \& Trade-Off Analysis



\### Iteration 01 — Folding Scissor-Trestle Floor

\* \*\*Concept:\*\* An expandable ribbed composite shell supported underneath by a scissor-trestle linkage (2900 mm × 2993 mm deployed).

\* \*\*Identified Limitations:\*\*

&#x20; 1. \*\*Poor Stowed Geometry:\*\* While the scissor linkage collapsed narrowly in width (114.6 mm), its length has to be \*\*3079.6 mm\*\* to fir the geometry whilst expanded. This is completely impractical and eliminates the advantage of collapsing the tunnel.

&#x20; 2. \*\*Non-Flush Surface:\*\* Overlapping linkage bars created vertical steps (50 mm vs 100 mm) in the fabric above. This would become a trip hazard and prevent smooth rover/trolley transit.

&#x20; 3. \*\*High Pin Shear:\*\* Cantilevered floor loads concentrated bending moments directly onto small pivot bolts.

\* \*\*Files:\*\* \[Assembly Drawing (PDF)](iteration-01/full\_airlock/drawings/airlock\_assem\_drawing.pdf) | \[Trestle Drawing (PDF)](iteration-01/trestle/drawings/trestle\_assem\_drawing.pdf) | \[Interactive 3D STL](iteration-01/full\_airlock/models/airlock\_assem.STL)



\### Iteration 02 — 6-Stage Backwards-"C" Cam Telescopic Floor

To eliminate lateral elongation and achieve a continuous flat floor, the trestle was replaced with a \*\*6-stage nested rectangular bar system\*\* (Stage 1 at 100 mm height stepping down by 9 mm per stage to Stage 6 at 55 mm height) housed inside stepped pockets in the main airlock ribs.



\* \*\*Key Solutions:\*\*

&#x20; \* \*\*True 5:1 Axial Nesting:\*\* Six 600 mm stages (480 mm main body + 120 mm stepped tenon) collapse completely inside the \*\*600 mm\*\* outer housing (Stage 1) and deploy to \*\*3000 mm\*\*.

&#x20; \* \*\*Coplanar Flush Top Surface 0.0 mm step):\*\* Standard telescopic rails sit in a staircase profile when extended. Here, each stage's 120 mm tenon is stepped down by 4.5 mm at the top and guided upward by 4.5 mm at the end of its travel so all six top faces lock onto the exact same horizontal plane.

&#x20; \* \*\*Backwards-"C" Cam Track \& Gravity Lock:\*\* Rather than a straight diagonal ramp (which would cause the stepped tenon shoulder to collide with the outer tube mouth), the cam slot travels horizontally to clear the mouth, rises vertically, and hooks slightly locking the pegs into an upper pocket so floor loads cannot collapse the mechanism.

&#x20; \* \*\*Staggered Track Elevations (`8.0 mm` offset):\*\* Each stage's pins and cam slots are offset vertically by `8.0 mm` relative to the adjacent stage, preventing internal peg-to-peg collisions when fully collapsed.



| \*\*Telescopic Rail Assembly (Deployed \& Stowed)\*\* | \*\*Integrated Rib Housing (main\_body)\*\* |

| :---: | :---: |

| !\[Telescopic Rails Render](iteration-02/telescopic\_rails/renders/extended\_render.png) | !\[Main Body Render](iteration-02/main\_body/renders/top\_right.png) |

| \[Telescopic Rails Engineering Drawing (PDF)](iteration-02/telescopic\_rails/drawings/telescopic\_rails\_drawing.pdf) | \[Main Body Engineering Drawing (PDF)](iteration-02/main\_body/drawings/main\_body\_drawing.pdf) |



\---



\## Key Specifications Comparison



| Parameter | Iteration 01 (Trestle) | Iteration 02 (Telescopic) |

| :--- | :--- | :--- |

| \*\*Deployed Length\*\* | 2900 mm | 3000 mm |

| \*\*Stowed Footprint\*\* | 3080 mm (lateral elongation) | 600 mm (fully nested) |

| \*\*Floor Top Profile\*\* | Stepped / uneven (70 mm variance) | \*\*Coplanar flush (0.0 mm step)\*\* |

| \*\*Housing Integration\*\* | External sub-frame | Integrated stepped rib pockets |

| \*\*CAD Configuration\*\* | Static / separate folded models | Multi-configuration (extended / collapsed) |



\---



\## Repository Structure \& Quick Links



\* \*\*\[Full Airlock Assembly Drawing — Iteration 02 (PDF)](iteration-02/full\_airlock/drawings/airlock\_assem\_drawing.pdf)\*\*

\* \*\*Interactive 3D Models (Viewable directly in GitHub):\*\*

&#x20; \* \[Full Airlock Assembly — Iteration 02 (.STL)](iteration-02/full\_airlock/models/airlock\_assem.STL)

&#x20; \* \[Telescopic Rails — Extended 3000mm (.STL)](iteration-02/telescopic\_rails/models/tub\_assem\_extended.STL)

&#x20; \* \[Telescopic Rails — Collapsed 600mm (.STL)](iteration-02/telescopic\_rails/models/tub\_assem\_collapsed.STL)

\* \*\*Native SolidWorks Files:\*\* All .SLDPRT, .SLDASM, .SLDDRW, and SolidWorks Visualize (.svpj) files are organized inside iteration-01/ and iteration-02/.



