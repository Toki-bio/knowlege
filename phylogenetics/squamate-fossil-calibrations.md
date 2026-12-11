---
title: Fossil calibrations for dating squamates (lizards, snakes, tuatara)
type: reference
---

> Type: reference

# Fossil calibrations for dating squamate trees: what each source gives, and where sources disagree

A digest of the published fossil calibrations used to date trees of lepidosaurs (tuatara, lizards, snakes, amphisbaenians) with a relaxed molecular clock (MCMCtree, BEAST, r8s). For each source: the nodes, the fossils, the minimum and maximum ages as printed, verbatim quotes with page numbers, and the weak points. Ages are in millions of years ago (Ma).

**Abbreviations.** MRCA = most recent common ancestor; Ma = million years ago; Myr = million years; MCMCtree = the Bayesian dating program of the PAML package (phylogenetic analysis by maximum likelihood); BEAST = Bayesian evolutionary analysis by sampling trees; r8s = penalized-likelihood dating program; soft maximum = an upper bound that the prior may exceed with a small probability (usually 2.5 %); hard minimum = a lower bound the age may not go below.

**Main findings in six lines.**
1. Benton et al. 2015 bound the deep nodes: crown Diapsida 255.9-295.9, Lepidosauria 238-252.7, crown Squamata 168.9-209.5 Ma. It gives no node inside Squamata.
2. Jones et al. 2013 give 14 minimum-only calibrations, 12 of them inside Lepidosauria (gekkotans, xantusiids, amphisbaenians, anguimorphs, chameleons, agamids, pleurodontans). They have no maxima and no node inside snakes.
3. Head 2015 gives ten snake nodes: the snake total clade, crown Alethinophidia (93.9-100.5 Ma), and boid and pythonid nodes. Most of the boid and pythonid nodes have a minimum only.
4. Head's soft maximum for the snake total clade (~113 Ma) cannot be combined with an anguimorph minimum of about 145-148 Ma (*Dorsetisaurus*, used by Jones) when Anguimorpha is in the snakes' sister clade. Head says so himself. That is the topology of molecular trees.
5. Head, Mahlow and Müller 2016 add ten caenophidian nodes: Caenophidia 66-72.1 Ma, Colubroidea 50.5-72.1 Ma, (Colubridae + Elapoidea) at least 30.9 Ma, and younger nodes in *Acrochordus*, vipers, elapids and colubrids.
6. The tuatara genome paper (Gemmell et al. 2020) used Head's snake-total-clade bounds for the python-cobra node. That node is inside crown Serpentes, where Head says his record does not calibrate.

**How to read the entries.** "Read in full" means I opened the whole text (PDF or PubMed Central (PMC) full text) and checked every number and quote against it. Page numbers are the printed pages for Head 2015 and the PDF pages of the extracted text for Benton 2015.

---

<!-- lit-index:start -->
<nav class="lit-index" markdown="0">
<h2 id="index-of-works">Index of works (5)</h2>
<p class="lit-index-sec">1. Deep nodes (amniotes, reptiles, lepidosaurs, crown squamates)</p>
<ol><li value="1"><a href="#src-1">Benton et al. 2015 - Constraints on the timescale of animal evolutionary history</a></li><li value="2"><a href="#src-2">Jones et al. 2013 - Integration of molecules and new fossils supports a Triassic origin for Lepidosauria (lizards, snakes, and tuatara)</a></li></ol>
<p class="lit-index-sec">2. Snakes</p>
<ol><li value="3"><a href="#src-3">Head 2015 - Fossil calibration dates for molecular phylogenetic analysis of snakes 1: Serpentes, Alethinophidia, Boidae, Pythonidae</a></li><li value="4"><a href="#src-4">Head et al. 2016 - Fossil calibration dates for molecular phylogenetic analysis of snakes 2: Caenophidia, Colubroidea, Elapoidea, Colubridae</a></li></ol>
<p class="lit-index-sec">3. How a genome paper applied these calibrations</p>
<ol><li value="5"><a href="#src-5">Gemmell et al. 2020 - The tuatara genome reveals ancient features of amniote evolution</a></li></ol>
</nav>
<!-- lit-index:end -->

## 1. Deep nodes (amniotes, reptiles, lepidosaurs, crown squamates)

<hr class="entry-sep" id="src-1">

### Benton, Donoghue, Vinther, Asher, Friedman, Near (2015). Constraints on the timescale of animal evolutionary history. Palaeontologia Electronica 18.1.1FC

*Summary.* A list of fossil-based minimum and soft-maximum ages for nodes across animals, written for molecular dating. For reptiles it gives crown Amniota, Reptilia, crown Diapsida, Archosauria, Lepidosauria, crown Squamata and the bird nodes. Read in full for the amniote, reptile and bird nodes (47-55). **Source:** DOI [10.26879/424](https://doi.org/10.26879/424) (Crossref checked); open access, palaeo-electronica.org.

<details markdown="1">
<summary>Details</summary>

| node (Benton number) | fossil | minimum (Ma) | soft maximum (Ma) |
|---|---|---|---|
| 47 crown Amniota | - | 318 | 332.9 |
| 48 Reptilia | - | 255.9 | 295.9 |
| 49 crown Diapsida (archosaur line vs lepidosaur line) | *Protorosaurus speneri* | 255.9 | 295.9 |
| 50 Archosauria | - | 247.1 | 260.2 |
| 51 Lepidosauria (tuatara vs squamates) | Vellberg jaws (Jones et al. 2013) | 238 | 252.7 |
| 52 crown Squamata | *Bharatagama rebbanensis*, Kota Formation, India | 168.9 | 209.5 |
| 53/54 Neornithes, Neognathae (birds) | - | 66 | 86.8 |

- Crown Diapsida maximum: "this possibly exaggerated soft maximum constraint" (PDF p. 52-53). The authors keep it because suitable rocks of mid-Permian age are scarce.
- Crown Squamata, the fossil (PDF p. 55-56): *Bharatagama* "shows numerous apomorphies of the acrodont Iguania". "Minimum Age. 168.9 Ma"; "Soft Maximum Age. 209.5 Ma".
- Crown Squamata, why the maximum is 209.5 (PDF p. 56): small diapsid fossils are rare before the Rhaetian, and "209.5 Ma by Gradstein et al. (2012, p. 716), and we select the oldest of these estimates".
- Crown Squamata, the rock age (PDF p. 56): the Kota Formation Upper Member is "Toarcian to ?Aalenian", with an age range of 182.7-170.3 Ma.
- Lepidosauria (PDF p. 55): the soft maximum is 252.7 Ma, the base of the Triassic. The minimum uses the same Vellberg jaws as Jones et al. 2013.
- Crown Squamata, topology (PDF p. 56): Benton discusses that morphological and molecular trees disagree on the deep squamate split, and so on which subclades define the node.

</details>

*Weaknesses and contradictions.*
- The authors themselves call the crown Diapsida maximum "possibly exaggerated".
- *Bharatagama* is placed in acrodont Iguania. In molecular trees Iguania lies inside Toxicofera (with snakes and anguimorphs). If the placement is right, the fossil constrains a node well above the base of crown Squamata, and the 168.9 Ma minimum on crown Squamata is a safe but loose use of it. This is my reading, not a statement of the source.
- Crown Squamata: Jones et al. 2013 estimated 193 Ma (176-213.2). The upper end of that interval lies just above Benton's soft maximum of 209.5.
- No other publication contradicting these bounds was checked.

<hr class="entry-sep" id="src-2">

### Jones, Anderson, Hipsley, Müller, Evans, Schoch (2013). Integration of molecules and new fossils supports a Triassic origin for Lepidosauria (lizards, snakes, and tuatara). BMC Evolutionary Biology 13:208

*Summary.* Describes the Middle Triassic Vellberg jaws (Germany) as the oldest lepidosaur. Uses them with 13 other fossils as minimum ages in a BEAST analysis of lepidosaur divergence times. Lepidosauria comes out at 242 Ma (238-249.5) and crown Squamata at 193 Ma (176-213.2). Read in full (PMC full text, calibration list and Table 2); Additional file 1 (the full justification of each fossil) not opened. **Source:** DOI [10.1186/1471-2148-13-208](https://doi.org/10.1186/1471-2148-13-208) (Crossref checked); open access, PMC4016551.

<details markdown="1">
<summary>Details</summary>

| code | node as printed | fossil | minimum (Ma) |
|---|---|---|---|
| X | Archosauromorpha-Lepidosauromorpha | *Protorosaurus* sp. | 255 |
| Y | *Alligator*-*Passer montanus* (crown Archosauria) | *Ctenosauriscus koeneni* | 247 ("to 256 Mya" in the text) |
| CN1 | *Sphenodon*-*Varanus* (Lepidosauria) | Vellberg jaws (this paper) | 238 |
| CN2 | *Eublepharis*-*Sphaerodactylus* (Gekkonidae as printed) | *Yantarogekko balticus* | 44 |
| CN3 | *Xantusia*-*Cordylus* | *Palaeoxantusia fera* | 61 |
| CN4 | Lacertidae-Amphisbaenia | *Plesiorhineura tsentasi* | 61 |
| CN5 | *Python*-*Elgaria* (Serpentes-Anguimorpha) | *Dorsetisaurus* sp. | 148 |
| CN6 | *Varanus*-*Lanthanotus* | *Saniwa ensidens* | 48 |
| CN7 | *Heloderma*-*Anniella* | *Primaderma nessovi* | 98 |
| CN8 | *Elgaria*-*Ophisaurus* | *Ophisaurus* sp. (UK) | 33 |
| CN9 | *Chamaeleo*-*Calumma* | *Chamaeleo* sp. (Czech Republic) | 19 |
| CN10 | *Physignathus*-*Ctenophorus* | *Physignathus* sp. (Australia) | 16 |
| CN11 | *Gambelia*-*Anolis* (Pleurodonta) | *Afairiguana avius* | 48 |
| CN12 | *Shinisaurus*-*Elgaria* | *Dalinghosaurus longidigitus* | 128 |

- How the minima were used: "All fossils were used as a hard minimum age constraint to the node below the hypothesized branching of the fossil lineage."
- The prior above each minimum: "the exponential prior was used and the mean set consistently to 4.0 for all constraints (Table 2)". The text also says: "In absolute ages this prior distribution means an age interval of about 15–20 million years, with low probability of being older."
- The topology assumed: "Iguania is sister group to Serpentes + Anguimorpha". So CN5 (*Python*-*Elgaria*) is the node of snakes plus anguimorphs.
- Results, from the text: crown Lepidosauria "242 Mya (238–249.5)"; crown Squamata "193 Mya (176–213.2)"; Gekkota 76 Mya (52-101).

</details>

*Weaknesses and contradictions.*
- No maxima are given. The only upper limit is the shape of the exponential prior, set to the same value for every node by the authors' choice.
- CN2 is printed as "Gekkonidae", but *Eublepharis* vs *Sphaerodactylus* is a deeper node (it spans several gekkotan families). Anyone using CN2 for a younger gekkotan node must treat it as a safe minimum only.
- CN5: Head 2015 (DOI [10.26879/487](https://doi.org/10.26879/487), p. 4) gives about 145 Ma (base of the Berriasian) for *Dorsetisaurus*, or about 152 Ma if Tithonian specimens are confirmed. That differs from Jones's 148.
- Head 2015 also sets a soft maximum of ~113 Ma on the snake total clade. That cannot hold together with CN5 on the snakes-plus-anguimorphs node (see the Head entry).
- Jones's own estimates for crown Gekkota and Iguania are younger than some fossils the authors discuss (*Cretaceogekko*, *Hoburogekko*, *Bharatagama*); the paper says so itself.


## 2. Snakes

<hr class="entry-sep" id="src-3">

### Head (2015). Fossil calibration dates for molecular phylogenetic analysis of snakes 1: Serpentes, Alethinophidia, Boidae, Pythonidae. Palaeontologia Electronica 18.1.6FC

*Summary.* Ten snake nodes with a specimen-based fossil, a hard minimum and, where possible, a soft maximum. It covers the snake total clade, crown Alethinophidia, aniliids and tropidophiids, boid subfamilies and genera, charinids, and pythonids with their sister *Loxocemus*. Caenophidia (colubroids, vipers, elapids) is left for a second part. Read in full (pages 1-13; the rest is references). **Source:** DOI [10.26879/487](https://doi.org/10.26879/487) (Crossref checked); open access, palaeo-electronica.org.

<details markdown="1">
<summary>Details</summary>

| # | node calibrated (Head's wording, shortened) | fossil | minimum (Ma) | soft maximum (Ma) | page |
|---|---|---|---|---|---|
| 1 | total clade Serpentes vs nearest crown sister (Iguania, Anguimorpha, or both) | "*Coniophis*" OMNH 33520, Cedar Mountain Formation, Utah | 98.32 | ~113 | 2-4 |
| 2 | total clade (Aniliidae + Tropidophiinae) vs total clade Macrostomata (crown Alethinophidia) | *Haasiophis terrasanctus*, 'Ein Yabrud | 93.9 | 100.5 | 5 |
| 3 | total clades Aniliidae vs Tropidophiidae | *Australophis anilioides*, Allen Formation, Argentina | 72.1 | indeterminate | 6 |
| 4 | Boinae vs Erycinae | *Titanoboa cerrejonensis* | 58 | ~64 | 6-7 |
| 5 | *Corallus* vs (*Chilabothrus* + (*Epicrates* + *Eunectes*)) | *Corallus priscus* | 50.2 | ~64 | 7 |
| 6 | *Epicrates* vs *Eunectes* | *Eunectes stirtoni* | 12.375 | indeterminate | 8 |
| 7 | Ungaliophiinae vs Charininae | "*Calamagras*" *weigeli* | 35.2 | indeterminate | 8 |
| 8 | *Charina* vs *Lichanura* | UNSM 125562, a caudal tail club | 18.7 | indeterminate | 9 |
| 9 | Loxocemidae vs Pythonidae | "*Ogmophis*" *compactus*, PTRM 19378 | 35.2 | indeterminate | 9 |
| 10 | *Morelia* vs *Liasis* | *Morelia riversleighensis* | 12.5 | indeterminate | 10 |

- Node 1, the minimum: an argon-argon (Ar/Ar) date of 98.39 ± 0.07 Ma is "used as the hard minimum age for Serpentes" (p. 3-4). The soft maximum, ~113 Ma, is the Aptian-Albian boundary (p. 3).
- Node 1, what the record cannot calibrate (p. 4): it "limits calibration to a minimum age for Serpentes relative to the most closely related crown taxon and not calibrations within the clade."
- Node 1, the topology problem (p. 4): the record is used "with the explicit recognition that a resolved sister taxon relationship between either Serpentes and Anguimorpha or Iguania and Anguimorpha requires a much older first occurrence for Pan-Serpentes".
- Node 1, *Dorsetisaurus* (p. 4): if *Dorsetisaurus* is an anguimorph, the snake total clade is at least about 145 Ma, or about 152 Ma with Tithonian specimens.
- Node 2 (p. 5): "Minimum Age. 93.9 Ma." "Soft Maximum Age. 100.5 Ma." The range is the Cenomanian. Head notes that *Haasiophis* has also been placed on the snake stem.
- Node 2, the clade name (p. 5): Head notes that molecular analyses do not explicitly identify Macrostomata.
- Node 9 (p. 9): Head calls the assignment of specimens to "*Ogmophis*" *compactus* "problematic", so he uses the specimen, not the name.

</details>

*Weaknesses and contradictions.*
- Node 1's soft maximum (~113 Ma) contradicts Jones et al. 2013 CN5 (DOI [10.1186/1471-2148-13-208](https://doi.org/10.1186/1471-2148-13-208), minimum 148 Ma from *Dorsetisaurus* on snakes plus anguimorphs). The two fall on the same node whenever Anguimorpha is in the snakes' sister clade. That is the case in Jones's tree and in molecular trees where Iguania and Anguimorpha group together. Head states the problem himself (quote above). In such trees the node-1 maximum should not be used.
- Node 2 depends on *Haasiophis* being a crown alethinophidian. Head notes the alternative stem-snake placement, under which node 2 has no calibration.
- There is no calibration for crown Serpentes (blind snakes vs all others). Caenophidia is covered in part 2 (Head, Mahlow, Müller 2016, next entry).
- Gemmell et al. 2020 (DOI [10.1038/s41586-020-2561-9](https://doi.org/10.1038/s41586-020-2561-9)) used node 1's bounds for a node inside crown Serpentes (see the next entry).

<hr class="entry-sep" id="src-4">

### Head, Mahlow, Müller (2016). Fossil calibration dates for molecular phylogenetic analysis of snakes 2: Caenophidia, Colubroidea, Elapoidea, Colubridae. Palaeontologia Electronica 19.2.2FC

*Summary.* The second part of Head's series: ten calibrations for caenophidian snakes (acrochordids, vipers, colubrids, elapids and relatives). Each rests on vertebrae or skulls diagnosed by characters, not by general resemblance, so only ten nodes could be justified. The topology used is Pyron et al. 2013a. Calibration entries read in full (pages 3-11). **Source:** DOI [10.26879/625](https://doi.org/10.26879/625) (Crossref checked); open access, palaeo-electronica.org.

<details markdown="1">
<summary>Details</summary>

| # | node calibrated (shortened) | fossil | minimum (Ma) | maximum (Ma) | page |
|---|---|---|---|---|---|
| 1 | total clade Caenophidia vs nearest crown sister, Booidea | *Krebsophis thobanus*, Wadi Milk Formation, Sudan | 66 | 72.1 | 3-4 |
| 2 | total clade Colubroidea vs (*Acrochordus* + Xenodermatidae) | *Procerophis sahnii*, Cambay Formation, India | 50.5 | 72.1 | 4 |
| 3 | *Acrochordus javanicus* vs (*A. arafurae* + *A. granulatus*) | *Acrochordus dehmi* | 18.05 | 23.03 | 5 |
| 4 | Crotalinae vs Viperinae | "*Vipera aspis* complex" | 20.0 | 23.8 | 5 |
| 5 | total clade (Colubridae + Elapoidea) | *Coluber cadurci* | 30.9 | indeterminate | 6-7 |
| 6 | *Naja* vs *Haemachatus* | *Naja romani* | 17.0 | indeterminate | 7 |
| 7 | *Laticauda* vs Oxyuraninae | *Incongruelaps iteratus* | ~10 | indeterminate | 8-9 |
| 8 | *Bungarus bungaroides*, *B. flaviceps* and the *B. fasciatus* clade | *Bungarus* sp. | 10.215 | indeterminate | 9 |
| 9 | clade subtended by *Heterodon* and *Farancia* | *Paleheterodon tiheni* | ~12.08 | indeterminate | 9 |
| 10 | *Pantherophis* vs *Pituophis* | *Pantherophis* | 11.93 | indeterminate | 11 |

- Node 1, why Maastrichtian (p. 3-4): the Wadi Milk Formation was dated as Cenomanian from pollen and fish. The authors argue that its snake fauna fits a Maastrichtian age; otherwise several snake groups would need a range extension of "at least 20 million years".
- Node 1, what it calibrates (p. 4): russellophiids lack the vertebral traits of crown Caenophidia, so the fossil record of the clade "can only calibrate the caenophidian total clade".
- Node 2, the topology (p. 5): the *Acrochordus* record also constrains Xenodermatidae following Pyron et al. 2013a. However, "xenodermatids are more closely related to colubroids than Acrochordus in the topology of Pyron et al. (2013b)".
- Node 5 (p. 7): *Coluber cadurci* "provides a calibration for the total clade of (Colubridae+Elapoidea) but cannot constrain divergences within the clade".
- Maxima: nodes 1-4 print "Maximum Age" rather than the "Soft Maximum Age" heading used elsewhere in the series. The paper does not say whether these are meant as hard bounds.

</details>

*Weaknesses and contradictions.*
- Node 1's age depends on re-dating the Wadi Milk fauna from Cenomanian (about 94-100 Ma) to Maastrichtian. The authors base this on how the snake fauna compares with faunas elsewhere and on the age of a neighbouring formation, not on a direct date. If the Cenomanian age is right, *Krebsophis* would be Cenomanian (about 94-100 Ma), far older than the 66-72.1 Ma bounds.
- Nodes 1 and 2 share the same maximum, 72.1 Ma. In a dating run the Colubroidea node is then bounded only by the Caenophidia bound, so it cannot exceed it.
- Node 2 is defined against (*Acrochordus* + Xenodermatidae), which is not a clade in Pyron et al. 2013b. The authors say so themselves (quote above).
- Head 2015 (DOI [10.26879/487](https://doi.org/10.26879/487), p. 11) said Booidea "can be calibrated to no younger than Maastrichtian based on the oldest record of Caenophidia". That matches node 1 here, so the two parts agree.

## 3. How a genome paper applied these calibrations

<hr class="entry-sep" id="src-5">

### Gemmell et al. (2020). The tuatara genome reveals ancient features of amniote evolution. Nature 584:403-409 (dating part only)

*Summary.* Dated a tree of amniote genomes with r8s from 4-fold degenerate sites, with fossil bounds taken from Benton et al. 2015 and Head 2015, and estimated Lepidosauria at about 251-252 Myr. Main text and Supplementary Information read in full. The PSMC part of this paper is digested on the [reptile demographic inference page](../population-genetics/reptile-demographic-inference/). **Source:** DOI [10.1038/s41586-020-2561-9](https://doi.org/10.1038/s41586-020-2561-9) (Crossref checked); open, PMC7116210.

<details markdown="1">
<summary>Details</summary>

- Fossil bounds used in r8s, as printed in the Supplementary Information:

  | node | bounds (Ma) | source |
  |---|---|---|
  | Diapsida | minimum 255.9 | Benton 2015 |
  | Archosauria | minimum 247.1 | Benton 2015 |
  | Mammalia | 164.9-201.5 | Benton 2015 |
  | Neognathae | 66-86.8 | Benton 2015 |
  | Serpentes, "the TMRCA of python and cobra" | 98.32-113 | Head 2015 |

- Root fixed at 352 Ma and amniotes at 312 Ma.
- Lepidosauria estimate: 251.2 Myr with the fossil set, 252 Myr when fixed in the TimeTree-based run.
- A BEAST run with normal priors (for example Diapsida mean 276, standard deviation 7) is described, but no results from it are reported.

</details>

*Weaknesses and contradictions.*
- "The TMRCA of python and cobra" (TMRCA = time to the most recent common ancestor) is crown Alethinophidia, inside crown Serpentes. Head 2015 (p. 4) says his 98.32 Ma record calibrates the snake total clade against its sister "and not calibrations within the clade".
- Head's own node for crown Alethinophidia is 93.9-100.5 Ma. So the paper's minimum of 98.32 on that node is stricter than its source allows. The 113 Ma ceiling still holds as an upper bound for this younger node.
- The Lepidosauria age comes from a run with a fixed root, so it is not an independent estimate.
- These two points are my reading of the paper against its sources, not statements in the paper.


## Source requests (not opened; I do not guess their content)
1. Burbrink et al. 2020 calibration table (Dryad, DOI [10.5061/dryad.sm6jb0p](https://doi.org/10.5061/dryad.sm6jb0p) (DataCite checked), file `Table_S2_Calibration_points_for_Squamata_phylogeny.xlsx`): blocked to automatic download.
2. Zheng and Wiens 2016, DOI [10.1016/j.ympev.2015.10.009](https://doi.org/10.1016/j.ympev.2015.10.009): paywalled calibration appendix.
3. Title et al. 2024, calibration list in Data S1 inside the data archive, DOI [10.5061/dryad.p5hqbzkvb](https://doi.org/10.5061/dryad.p5hqbzkvb) (DataCite checked; about 2 GB).
4. Jones et al. 2013, Additional file 1 (justification of each fossil).
