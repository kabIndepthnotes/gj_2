all:lit-gun lit-player lit-main lit-platform lit-level
	
lit-gun:
	lit --tangle lits/gun.lit --out-dir scripts
	lit --weave lits/gun.lit --out-dir docs
	lit --tangle lits/light_beam.lit --out-dir scripts
	lit --weave lits/light_beam.lit --out-dir docs

lit-player:
	lit --tangle lits/player.lit --out-dir scripts
	lit --weave lits/player.lit --out-dir docs

lit-main:
	lit --tangle lits/main.lit --out-dir scripts
	lit --weave lits/main.lit --out-dir docs

lit-platform:
	lit --tangle lits/platform.lit --out-dir scripts
	lit --weave lits/platform.lit --out-dir docs

lit-level:
	lit --tangle lits/level.lit --out-dir scripts
	lit --weave lits/level.lit --out-dir docs

# lit-light-shape:
# 	lit --tangle lits/light_shape.lit --out-dir scripts
# 	lit --weave lits/light_shape.lit --out-dir docs

server:
	ls lits/* | entr -s "make"
