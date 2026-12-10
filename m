Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928664;
	b=0eKS8tMgtJPlNFfgM1zVNIcOruBaDMyb0ngBGNvnKqq4x357aVJc1WAOqE3IpybeFqwu
	 pNJZzHfXjSX7rPWu98x5RmF7OVZ2Gm45But4qZ/lVquzHBTltrCCVX3piYcZ8s+YECEaG
	 lo5PEUHQtyAwz9M4uwWoznzq7fvi9HAz4vRMN+LWo8mZ2UJKSmFK4mT58YdvRDKYPQBga
	 VSqmBmHxcDLPkjwT+mBCs6X2dFPVXwGqgzHwwuZ5XZMC00ocjg960HEoHEFl/lXHsicgt
	 hxNx8Od37ZOBCxiWFsMXZiLSgOccuVnGgDuokFOKXSKEpyOuek52GL3xP8Kv0T2fVJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928664;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Jgl5ZJFLSnQj0d8eno2VfLipw+aM1Zo5QiLCQSzDVDo=;
	b=t6fpejFm7jz+l3VTcL/YfJwdtNGA67DpUYOMVKLTXBw4VYWgs836SjogpIAEBp99qyIn
	 D3xG49lTVGwLhzf+XGl7GVY8pmBTRYzbGp6RpoteGx3iLQIdavC/v585IWQcZgtn6TXmn
	 97nHr2lsqck8OzvFOvvUV8NGy0HyNMmky3Mcr91f+5RXQLC9kPNnwPNztaAzGVjj3qsGB
	 LnKewBGxNucrnCxQu4AEpYCHGfy2rPeZDIqZ0MmJTGMx/7Zgfak0lQ4JkrDAGXUM/Oif2
	 JMEDi88+YbHLq1hQtqHoxr4KWeGh77GiHdYUK74wmYiHZlKlGZRTF1ttbLTveT4Ye8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b="gQZ/8r1p";
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E26606A31D
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 18:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=gQZ/8r1p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796928661; x=1797187861;
	bh=Jgl5ZJFLSnQj0d8eno2VfLipw+aM1Zo5QiLCQSzDVDo=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=gQZ/8r1pfM7SYA9VrDv0AjbVzlJpeNOIbbzKUFErfZLA/aaGIgGsrKF+8eD6EGosl
	 WkPlxB1jrp0XGbod1Y46lSAq7XKrWDC3ZuxXFBNYrxuY7AmnaMPgR6ABNtN7nDgoa1
	 oTbdSz/xFCIr1DLn1DS+2c+cD/vDxTUVosqahd1tMbz28JqUQWseQ8E+PCAOkfllnH
	 bD4ZyRPF4sgYTh+87zBsOUCbYd1ammjRHURrfbSL0h5oBPIYtxc62gKIyiD5YHEtaZ
	 7EiQfa5qjrXq62DZVSqROp0TrBo6fNbLnOK682npbymPxoBiPxjOqSP2DSpgY5CjmE
	 QPeNZTrMVG31w==
X-Pm-Submission-Id: 4jlhcJ0B1rz2ScNR
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH] ocfs2/cluster: keep a restarted node out until it is reported down
Date: Thu, 10 Dec 2026 19:50:42 +0100
Message-ID: <20261210185025.2210243-1-nico.schmidt@pegaprox.com>
X-Mailer: git-send-email 2.43.0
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

o2hb keeps a node live while it is on the live list of at least one
heartbeat region and reports it down only when it leaves the last one.
A region drops a node after dead_threshold missed samples, or at once
when the node's heartbeat generation changes, that is when the node has
restarted its heartbeat in that region.  The node may join that region
again with the new generation after O2HB_LIVE_THRESHOLD samples.

When a node that heartbeats in several regions crashes and starts its
heartbeat again before the other regions have timed it out, the first
region drops it on the generation change while the other regions still
have it, and two samples later lets it join again with its new
generation.  The other regions then drop the old slots one after the
other, by generation change or by timeout, but the node is always live
in some region, so the node down event never fires.  o2dlm keeps the
dead node in its domain map: the locks it held are never recovered,
processes that need them hang, its journal is not replayed, and the
restarted node cannot join the domain ("Timed out joining dlm domain
... after 90200 msecs").

With global heartbeat, where every node heartbeats in all regions
independently of its mounts and starts them all at boot, this lasts
until the restarted node stops its heartbeat cleanly.  With local
heartbeat and several mounted volumes, it lasts until a mount of the
restarted node gives up and stops the heartbeat in that region.

Do not let a node join a region while it is live in other regions but
has stopped writing to all of them, that is while each of its other
live slots has missed at least O2HB_LIVE_THRESHOLD samples in a row.
The other regions then drop the old slots on their own, when the node
restarts its heartbeat there or when it times out, the last one reports
the node down, and the node joins with its new generation afterwards.
A node that keeps writing to one of its regions, as when a single
region is restarted, joins as before, and so does a node that is not
live anywhere.  No region drops a node earlier than before.

A restarted node needs O2HB_LIVE_THRESHOLD samples with its new
generation before it can join, so by then every old slot has missed at
least that many samples and the check cannot miss a restart.  A node
that is alive only misses that many samples in a row on all its other
regions when its writes stall there, and then its join is only put off
until it writes again or those regions drop it.

The sample counters of a slot are only touched by the thread of its
region, so record the result in a flag under o2hb_live_lock for the
threads of the other regions.

Reproduced on v7.4-rc5 with two QEMU nodes in global heartbeat mode,
four regions: after a hard reset, the restarted node started its
heartbeat again within the dead time; the other node never evicted it
(226 s and 223 s until the restarted node stopped its heartbeat by
hand, with dead times of 60 s and 120 s), and a writer in a directory
both nodes used hung all that time.  With this change the restarted
node was evicted when it had restarted the last region, or at the dead
time at the latest, the journal was replayed and the node could mount
again.  The analysis, the reproduction and this patch were prepared
with the help of an AI coding assistant (Claude Code).

Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Cc: stable@vger.kernel.org
Signed-off-by: Nico Schmidt <nico.schmidt@pegaprox.com>
---
 fs/ocfs2/cluster/heartbeat.c | 47 ++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/fs/ocfs2/cluster/heartbeat.c b/fs/ocfs2/cluster/heartbeat.c
index 7a18e71b5..471e747d1 100644
--- a/fs/ocfs2/cluster/heartbeat.c
+++ b/fs/ocfs2/cluster/heartbeat.c
@@ -195,6 +195,13 @@ struct o2hb_disk_slot {
 	u64			ds_last_generation;
 	u16			ds_equal_samples;
 	u16			ds_changed_samples;
+	/*
+	 * The node has missed at least O2HB_LIVE_THRESHOLD samples in a row
+	 * on this slot.  Updated under o2hb_live_lock at the end of each
+	 * o2hb_check_slot(), so that the threads of other regions can read
+	 * it.
+	 */
+	bool			ds_quiet;
 	struct list_head	ds_live_item;
 };
 
@@ -955,6 +962,26 @@ static void o2hb_set_quorum_device(struct o2hb_region *reg)
 	spin_unlock(&o2hb_live_lock);
 }
 
+/*
+ * True if the node is live in other regions, but has stopped writing to
+ * all of them.
+ */
+static bool o2hb_node_quiet_elsewhere(u8 node_num)
+{
+	struct o2hb_disk_slot *slot;
+
+	assert_spin_locked(&o2hb_live_lock);
+
+	if (list_empty(&o2hb_live_slots[node_num]))
+		return false;
+
+	list_for_each_entry(slot, &o2hb_live_slots[node_num], ds_live_item) {
+		if (!slot->ds_quiet)
+			return false;
+	}
+	return true;
+}
+
 static int o2hb_check_slot(struct o2hb_region *reg,
 			   struct o2hb_disk_slot *slot)
 {
@@ -1046,6 +1073,25 @@ static int o2hb_check_slot(struct o2hb_region *reg,
 	 * changes at any time during their dead time */
 	if (node && list_empty(&slot->ds_live_item) &&
 	    slot->ds_changed_samples >= O2HB_LIVE_THRESHOLD) {
+		/*
+		 * A node that is still live in other regions, but has
+		 * stopped writing to all of them, has most likely restarted
+		 * and is heartbeating here with a new generation.  If it
+		 * joined, this region would keep it live while the other
+		 * regions drop its old slots one after the other, by timeout
+		 * or generation change, and the node down event would never
+		 * fire.  Keep it out until the other regions have dropped
+		 * it, so that the last of them reports it down, or until it
+		 * writes to one of them again.
+		 */
+		if (o2hb_node_quiet_elsewhere(slot->ds_node_num)) {
+			mlog(ML_HEARTBEAT,
+			     "Node %d (id 0x%llx) is quiet elsewhere, not joining yet\n",
+			     slot->ds_node_num,
+			     (long long)slot->ds_last_generation);
+			goto out;
+		}
+
 		mlog(ML_HEARTBEAT, "Node %d (id 0x%llx) joined my region\n",
 		     slot->ds_node_num, (long long)slot->ds_last_generation);
 
@@ -1127,6 +1173,7 @@ static int o2hb_check_slot(struct o2hb_region *reg,
 		slot->ds_equal_samples = 0;
 	}
 out:
+	slot->ds_quiet = slot->ds_equal_samples >= O2HB_LIVE_THRESHOLD;
 	spin_unlock(&o2hb_live_lock);
 
 	if (queued)
-- 
2.43.0

