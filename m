Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928887;
	b=40RLWqZhByJVyASbxhZiA/LxQIJcTzKOC9N4/W/cpwm6xW6qi7kgZ4ORkQfPtev0Y8nr
	 cYDj0fCEOPpiYGscsNnnOnsYsj+Yfapw3GyDmzovdpo/YyCXoO+qbDVZU14VQMDJnYHZi
	 6dl6Tk/LU7L8l2CTY7satwNxXxooBd59Posfon4YBchTpqgNB9hXJFVevE1q0SPDIku5T
	 ZOJuz/LH21sUiMBbutnwaJeC5XAahtJc2Xvuzq8TZvsuCNoA3Vjq5hATtcZdERi1yrUpd
	 JiXXnNUP83CwejbV4qF9S5bzWpS7KlHPJNZYra5Edhns6CnrLsHA2OUZK9KNwJImWMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928887;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lQnO/uxqjLVLySGhyWRukQCkCXZjHgmkhhtcXySJriM=;
	b=oTd7SnA4Du/bTqmOcuwfFAYYU1krK7g+Im45WHP68+eT8I0/3uGOu7yHwPMcD4xWJlYw
	 p+CxxKWa1soZ2VGnQle40Nbf84cHNpHw3osAUbbpBBxvNEQrdqS8AiCtp9cXB6H5SxCBv
	 1i5wxZJrdjljvV5267CvSkkYegU4MrNYH3RVcXfFVpg+ZEu4UiaZPvRSRe1yH93BTLiOs
	 aoOiNFjzjk8CacEEiPXxfR2T20x+DxdrCZiXbdu2kStjA1VHhxh8JKNfbt7YrRIlOGGCT
	 nAxsLdwwC5j9/IFEXczkbJ3E0aHkCeQOtiXXDGpR3MEB1cwzTcbTjAICLcx5C4OnJhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=mKvK1CIy;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C02606A331
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 18:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C02606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=mKvK1CIy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796928884; x=1797188084;
	bh=lQnO/uxqjLVLySGhyWRukQCkCXZjHgmkhhtcXySJriM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=mKvK1CIyb8OPOJ9vY094hzqrn4IQO5Ux17akSy+qpQ7BWwxzWMvzjRzpbfYXq4QRV
	 xIzbZ4bCtJO55hlLp4X4O3IZP/MhLY49xk0lkY46xFHz959v3qqmrO9suO4vQY09GZ
	 FnQz4JUMwsu7kIwxYxk1BFbixNPDaxk06NQiVZtiPZHcNPYi1hNYFk4zpcobCEgwAZ
	 JjM7b2QTiuL31tF5f/D4kgvAsjY2gV9fseq9796E2jzQ6rdEnHj/NIWFR2kenr9ZOk
	 ntqcZ4Gn4muKVvziW6VmQO+zc2ZI901CJOJjTx4hJEjajiRglW71IOrtsSZdm5Iwqj
	 i9Um7geSGHGwg==
X-Pm-Submission-Id: 4jlhhd3G7Nz2ScNR
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH] ocfs2/cluster: keep a restarted node out until it is reported down
Date: Thu, 10 Dec 2026 19:54:40 +0100
Message-ID: <20261210185425.2210844-1-nico.schmidt@pegaprox.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210185025.2210243-1-nico.schmidt@pegaprox.com>
References: <20261210185025.2210243-1-nico.schmidt@pegaprox.com>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Some background and the test results for this patch.

Summary: with global heartbeat, a node that crashes and starts its
heartbeat again before the dead time is over is never evicted. The other
nodes see it leave one region at a time for about two seconds, never all
regions at once, so o2hb never runs the node down callbacks. o2dlm keeps
the dead node in the domain map, everything that needs one of its locks
hangs, and the restarted node cannot mount ("Timed out joining dlm
domain ... after 90200 msecs"). It lasts until the restarted node stops
its heartbeat cleanly, which evicts it within a second or two.

We first hit it on a three-node Proxmox cluster with four global
heartbeat regions on an iSCSI SAN: after SysRq-b, the node started its
heartbeat again 28 to 56 s later (dead time 60 s). The datastore hung on
the two other nodes for 18 minutes in one case and 3 minutes in the
other, until we stopped the heartbeat of the restarted node by hand. A
node that fences itself and reboots within the dead time
(kernel.panic=30 there) ends up in the same state.

Affected: reproduced on v7.4-rc5 (fe6ff8d5d675). heartbeat.c is the same
in next-20261127. The aggregation of the per-region live lists that
hides the generation change is in the first version of heartbeat.c
(a7f6a5fb4bde). With local heartbeat it only shows with two or more
mounted volumes and ends when the restarted node's mount gives up;
global heartbeat (54b5187b5a1a) made it permanent, because the regions
run independently of mounts and a booting node starts all of them first.

Reproduction on v7.4-rc5, two QEMU guests:
- o2cb cluster with two nodes, global heartbeat, four regions (a 4G data
  volume, mkfs.ocfs2 -b 4K -C 1M -T vmstore -N 4 --global-heartbeat,
  plus three 1G heartbeat volumes), O2CB_HEARTBEAT_THRESHOLD=31;
- data volume mounted on both, on each node a loop that creates, fsyncs
  and removes small files in one directory that both nodes use;
- hard reset of node 1 (QEMU "system_reset"); it starts o2cb at boot,
  which starts the heartbeat on all four regions, 30 to 100 s after the
  reset in our runs (host load varied; we raised the threshold to 61 for
  one pair of runs to keep the restart inside the dead time);
- on node 0, watch /sys/kernel/debug/o2hb/livenodes and
  /sys/kernel/debug/o2hb/<region>/livenodes, the kernel log, the writer
  and /sys/kernel/debug/o2dlm/<domain>/dlm_state.

Without the patch (two runs, dead time 60 s and 120 s): node 1 left the
live list of one region at a time and was back about 2 s later each
time; the global live map stayed "0 1"; o2net accepted the connection of
the new incarnation; no eviction; dlm_state showed "Domain Map: 0 1",
recovery INACTIVE; the writer on node 0 was blocked in
__ocfs2_cluster_lock (230 s and 223 s, until we ran "o2cb.init offline"
on node 1, which evicted it about 2 s later); a mount on node 1 failed
after the 90 s join timeout.

With the patch (four runs): node 1 left each region on its generation
change and stayed out ("is quiet elsewhere, not joining yet" with
ML_HEARTBEAT logging); it was evicted when it had restarted the last
region (48.7 s, 50.3 s and 119.8 s after the reset, the last one with a
dead time of 120 s) or, in one run where it came back late, at the dead
time; recovery and journal replay followed, node 1 joined all regions
again and could mount.

Other checks with the patch:
- one region removed and added again (o2cb
  remove-heartbeat/add-heartbeat plus o2cb.init online) on a live node
  with the volume mounted: the region let the node join again on the
  first sample, no eviction, no stall of the writers;
- crash without restart: eviction at the dead time, as before;
- clean leave (umount, o2cb.init offline): immediate, no stall;
- local heartbeat, one volume, the restarted node mounts it at boot:
  evicted on the generation change, as before;
- local heartbeat, two volumes: evicted at the dead time instead of
  150 s after the reset; the restarted node's first mount failed both
  with and without the patch (with: -107 from dlm_join_domain, because
  the node down event came while its join was in flight).

Why not simply treat a generation change as a node down: a restart of a
single region on a node that keeps running (the remove/add case above)
would then evict a live node. Evicting at the first generation change if
the node is quiet everywhere else would be faster, but would declare the
node dead in regions that have neither seen its generation change nor
timed it out. The patch keeps the rule that a region drops a node only
on its own evidence and only stops the new incarnation from hiding the
old one.

Not tested: more than two nodes, a crash of the lowest-numbered node,
real hardware or multipath (the guests run under nested virtualization,
so boot times varied), stable trees (the patch applies with fuzz to
v5.10 through v7.3, the join condition gained a node check in 7.4), and
the case of a node whose writes stall on all other regions while one of
its regions restarts, which we only reasoned about. No sparse or smatch
run.

The bug was found in our lab tests. The analysis, the reproduction on
v7.4-rc5 and the patch were done with Claude Code (an AI coding
assistant, model Claude Opus 5.5); it read the heartbeat, o2net and
o2dlm code, set up the two-node QEMU bench and ran the tests above. The
bench scripts and logs are available if you want them.

Best regards,
Nico
