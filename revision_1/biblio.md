## Synthèse des points clefs
* « observational limitations are compounded by challenges in modeling, resulting in global data assimilation models that do not constrain even the surface ocean state at scales smaller than large mesoscale eddies (Stammer et al. 2016) » [Manucharyan et al., 2026, p. 2]
* « However, state‐of‐the‐art DA systems (Lellouche et al., 2021) use GCM resolutions that only partially resolve mesoscale dynamics and so suffer high errors in SSH and surface currents at mesoscales due to unresolved eddy dynamics and the lack of high‐resolution 3D in‐situ observations. » [Martin et al., 2024, p. 2]
* un axe de différentiation des approches: observation vs. simulation learning. The latter allows for learning relationships between observed and unobserved variables, and predict unobserved variables (e.g. surface currents), at the expanse of potentially learning the model biases.
* See Martin et al 2025, Fig. 14 and Table A1 for comparison with other methods. 
« By focusing solely on surface state estimation, GenDA reconstructions outperform state‐of‐the‐art dynamical data assimilation systems, resolving SSH wavelengths twice as small as GLORYS 12 (Figure 14a). GenDA thus appears to provide a surface‐only, neural alternative to 3D dynamical GCM data assimilation. » [Martin et al., 2025, p. 28]
* comparaison VarDyn et NeurOST: Ubelmann, C., Le Guillou, F., Metref, S., Bellemin-Laponnaz, V., Ballarotta, M., &amp; Cosme, E. (2026). Advancing SWOT Science with VarDyn: Variational Reconstruction of Fine-Scale Ocean Dynamics. American Geophysical Union, Ocean Sciences Meeting, PS43B-03.


### Terminologie
- SDA = Score-based Data Assimilation

### OI-based products for surface currents
* globcurrent: Rio et al 2014, Rio 2015. see https://data.marine.copernicus.eu/product/MULTIOBS_GLO_PHY_UV_3D_MYNRT_015_003/description and copernicus myocean pro
* OSCAR, Bonjean et al 2002. see https://www.esr.org/data-products/oscar/
* BOSC, NOAA see https://scixplorer.org/abs/2022osts.confE.225C/abstract (poster) 

## Revue de biblio
Pas lu / regardé: 4DVarNets (Beauchamp et al 2022 GMDD, Fablet et al 2024 JAMES) and a bunch of other papers

### Manucharyan et al 2026 (ARMS)
*Deep learning to infer ocean dynamics* (review paper) <br/>
Traite plusieurs aspects, très (trop) synthétique. Sur l'augmentations d'observations : 1) Denoising / bias removal; 2) spatiotemporal interpolation / downsampling; 3) estimation of unobserved variables; 4) classification of dynamical features. Puis sur DA, ocean forecasting, and hybrid modelling

### Monkman et al 2026 (ESS)
*Spatiotemporal Mapping of Sea Surface Height and temperature Fields From Satellite Observations Using Score‐Based Data Assimilation* <br/>
produce continuous time series of SSHA and SST fields (separately) from sparse observations using diffusion models trained on LLC4320. OSSE test over North Atlantic: effective resolution between 20 and 90 km for SSHA, 10 and 40 km for SST; RMSEs between $0.6$ and $0.95$ for SSHA, $0.65$ and $0.95$ for SST

### Martin et al 2026 (preprint)
*Generative data assimilation highlights fronts as key regulators of  ocean energy cascade* <br/>
map ocean submesoscale energy cascade using generative DL to reconstruct kilometer-scale currents without gaps, applied to Agulhas. **GenLLC**, Learn prior on LLC4320, generation using SSH and SST jointly. Generate ensemble which contains realistic small-scale structures (while ensemble average, like single deterministic esitmates, is smoother). Lu rapidement : pas sûr s'ils utilisent les membres ou les moyennes d'ensemble.

### Verdy et al 2026 (ESS)
*SWOT observations constrain a 4d-var state estimate of the california current system* <br/>
4DVar with MITgcm (folowing ECCO methodology), california current calval crossover, 31 days time window. Effective constraint at scales as small as ∼70 km. 

### Martin et al 2025 (JAMES)
*Generative Data Assimilation for Surface Ocean State Estimation From Multi‐Modal Satellite Observations* <br/>
**GenDA**: SDA (also referred as generative data assimilation in the paper) to reconstruct snapshots of surface ocean state variables (SSH, SST, SSS, SSUV) from multi-modal satellite observations. Beaucoup de refs. Based on conditional diffusion model: unconditional score-based diffusion model is first trained on OGCM outputs (GLORYS12), then generation procedure of the diffusion model guided in a Bayesian manneer using observations -- adapted from Manshausen et al 2024 (atmospheric rdanalysis). Inputs are: L3: SSH (nadir + SWOT), SST; L4: SSH (ConvLSTM, Martin et al 2023), SST, SSS; UVatm ERA5. OSE experiments, compare with s-o-a DA (GLORYS 12), ML (UNet) and OI (DUACS) products -- and all methods in Ocean Data Challenge 2021 (SWOT removed)

### Martin et al 2024 (GRL)
*Deep Learning Improves Global Satellite Observations of Ocean Eddy Dynamics* <br/>
**NeurOST**: map SSH from sparse altimeter observations and gridded SST product via self-supervised learning (hence, observations-only learning), following Martin et al 2023. Patches are 960x960 km^2, use time window of 30 days (estimate single snapshot), kernel-weighted average to reconstruct full ocean map; Validation w.r.t. DUACS (MIOST), test on GLORYS12, and use it to infer EKE energy transfers.

### Martin et al 2023 (JAMES)
*Synthesizing Sea Surface Temperature and Satellite Altimetry Observations Using Deep Learning Improves the Accuracy and Resolution of Gridded Sea Surface Height Anomalies* <br/>
je crois que cc'est **ConvLSTM** L'intro fait un bon positionnement avec état de l'art DL, et SQG. Use L3 SSH + L4 SST. Method: ResNet encoder, separate ConvLSTMs, joint ConvLSTM, ResNet decoder. Compare with other methods (2021 data challenge), mange de peu 4DVarNet grace à SST en plus