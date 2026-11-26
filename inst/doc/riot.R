## -----------------------------------------------------------------------------
#| label: setup
library(riot)


## -----------------------------------------------------------------------------
extdata <- system.file("extdata", package = "riot")
list.files(extdata)


## -----------------------------------------------------------------------------
uf_left_vtk <- read_bundle(system.file(
  "extdata",
  "UF_left.vtk",
  package = "riot"
))
uf_left_vtk


## -----------------------------------------------------------------------------
length(uf_left_vtk)
nrow(uf_left_vtk@streamlines[[1L]]@points)


## -----------------------------------------------------------------------------
uf_left_vtp <- read_bundle(system.file(
  "extdata",
  "UF_left.vtp",
  package = "riot"
))
uf_left_fds <- read_bundle(system.file(
  "extdata",
  "UF_left.fds",
  package = "riot"
))
af_left_tck <- read_bundle(system.file(
  "extdata",
  "AF_left.tck",
  package = "riot"
))
cc_mid_trk <- read_bundle(system.file("extdata", "CCMid.trk", package = "riot"))


## -----------------------------------------------------------------------------
uf_left_meta <- read_bundle(
  system.file("extdata", "UF_left.vtk", package = "riot"),
  bundle_data = list(subject = "sub-01", hemisphere = "left")
)
uf_left_meta@bundle_data


## -----------------------------------------------------------------------------
small <- uf_left_vtk
small@streamlines <- small@streamlines[1:10]
length(small)


## -----------------------------------------------------------------------------
out <- file.path(tempdir(), "UF_left_copy.vtk")
write_bundle(uf_left_vtk, out)

# Round-trip: read it back
uf_left_copy <- read_bundle(out)
all.equal(uf_left_vtk, uf_left_copy)

