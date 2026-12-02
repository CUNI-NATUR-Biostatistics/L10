#----------------------------------------------------------#
# Verify approved local evidence for the L10 retrieval quiz
#----------------------------------------------------------#

library(here)

here::i_am("R/verify_pollslive_assets.R")

# These images are reviewed teaching inputs. Re-rendering them can change their
# bytes across R sessions and therefore makes immutable synchronization
# unreliable. R/render_pollslive_assets.R stays as their reproducible source;
# local PollsLive preparation verifies the approved bytes instead.
approved_assets <-
  c(
    "l09-aic.png" =
      "73a8dd1c74e7d19391055703b88f31a4b6afdb4c14dcd765c29b205add6f0ec7",
    "l09-r2-adjustovane.png" =
      "a9a9bb3b37830b51b0dd5699ba5a26e13945454ceb5b5135ec4470bbf3a9949f",
    "l09-postup.png" =
      "87fb3e085eca37e41f89a620b89e9887cafca03ec2f781b4a7e41e3e35306f1e"
  )

asset_paths <-
  here::here("pollslive", "assets", names(approved_assets))

missing_assets <-
  names(approved_assets)[!file.exists(asset_paths)]

if (length(missing_assets) > 0L) {
  stop(
    "Missing approved PollsLive evidence assets: ",
    paste(missing_assets, collapse = ", ")
  )
}

actual_checksums <-
  unname(
    vapply(
      asset_paths,
      digest::digest,
      character(1),
      algo = "sha256",
      file = TRUE
    )
  )

changed_assets <-
  names(approved_assets)[actual_checksums != unname(approved_assets)]

if (length(changed_assets) > 0L) {
  stop(
    "Approved PollsLive evidence assets changed: ",
    paste(changed_assets, collapse = ", ")
  )
}
