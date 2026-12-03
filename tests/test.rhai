// let req = new_req("https://api.snapcraft.io/v2/snaps/info/authy");
// req.head("Snap-Device-Series", "16");
// req.head("User-Agent", USER_AGENT);
// let obj = json(req.get()) @ "channel-map" @ 0 @ "version";
// rpm.version(obj.str());
// rpm.f = sub("2.2.2", "3.3.3", rpm.f);

// print(gh("Bonandry/adwaita-plus"));
print(env("PATH"));

// rpm.version("0.3.63");
// rpm.source(0, "https://github.com/Ultramarine-Linux/umpkg/archive/refs/tags/%{version}.tar.gz");

// let manifest = anda::cfg::load_file("/stuff/chubby/terra/anda.hcl");
// print(manifest);

// print(sourcearcade("flashprog"));
// print(sourcearcade_tag("flashprog"));
// print(sourcearcade_commit("flashprog"));
// print(sourcearcade_rawfile("flashprog", "main", "README.md"));
// print(hex("phoenix"));
// print(opam("dune"));
// print(cran("jsonlite"));
// print(npm("discord.js"));

// print(gems("ruby"));

// print(codeberg("valos/Komikku"));
// print(codeberg_tag("valos/Komikku"));
// print(codeberg_commit("valos/Komikku"));

// print(gitea("git.pika-os.com", "general-packages/falcond"));
// print(gitea_tag("git.pika-os.com", "general-packages/falcond"));
// print(gitea_commit("git.pika-os.com", "general-packages/falcond"));

// print(sourcehut("~alextee/libaudec"));
// print(sourcehut_commit("~alextee/libaudec"));

// print(gnome_extensions("live-lockscreen@nick-redwill"));
// print(ansible_galaxy("a10", "acos_axapi"));

// print(forgejo("forgejo.ellis.link", "continuwuation/continuwuity"));
// print(forgejo_tag("forgejo.ellis.link", "continuwuation/continuwuity"));
// print(forgejo_commit("forgejo.ellis.link", "continuwuation/continuwuity"));

// print(google("chromium/src"));
// print(google_commit("chromium/src"));
// print(tangled("tangled.org/core"));
// print(tangled_tag("tangled.org/core"));
// print(tangled_commit("tangled.org/core"));
// print(tangled_rawfile("tangled.org/core", "master", "docs/DOCS.md"));

// print(git_tags("https://github.com/FyraLabs/anda"));

// OCI registries (GHCR, Docker Hub, Quay, …); bare names like "alpine" go to Docker Hub.
// oci_tags(image) lists all tags, oci_tag(image) picks the newest version tag with two or more
// numeric parts (1.2.3, v0.10.0, 17.6, 2024.01.05; latest/main/sha-…/-alpine/prereleases are
// ignored), and oci_digest(image, tag) gives
// the "sha256:…" digest, which for multi-arch images is the digest of the index.
// print(oci_tags("quay.io/prometheus/node-exporter"));
// let image = "ghcr.io/ultramarine-linux/dashboard";
// let tag = oci_tag(image);
// rpm.version(tag);  // strip a leading "v" if the spec's Version shouldn't have it
// rpm.global("dashboard_digest", oci_digest(image, tag));

let obj = #{
    "a": 1,
    "b": 2 ,
    "c": #{
        "d": "e",
    },
    "bar": npm("discord.js")
};

// print(obj);
print(obj);
// funny template test
let t = template_file(obj,"tests/umpkg.spec.in");

print(t);
