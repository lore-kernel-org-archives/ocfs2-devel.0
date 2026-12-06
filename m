Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577718;
	b=1dBUylD+aF2Zky9jFCFWViOLueMNV+O+QvkW/ajetVsfbuZGIVeNPj9jyCttYV0S8EN7
	 tFzLeN/2Swo5MvhVTKT3FvpV5yuyv+Eex/betI/cDZR4wIdVHzNs7T0s3OvpCsJ03cO3+
	 sHiya745NVeylustjBO1sqZTAtiEhvb+3g8suNT/3qfhp9C0xbrRlB5R4Xetll+WbNpqY
	 3VBJ26gE1NHKJ99tVfeeGHa22Ica7KlhrSwWk7GfiHuHMDzIiMS4PUAV98tthCbuy1aMy
	 5xuCDa9xH4LByQfHBPu5SMUcXYZwyci2JE6cgMzTsN57VZwrcSXq2v6e6KKMWG8E8eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LnrEK8ECh3JXTtZOVEwYEaZS3X24hMvIrxmefAGDXrI=;
	b=SA0aQ1BHbZMaYAEw7/y9efpU/oLEv6E5HEuMAtkGWjQ9ldkpnlpEQKmpqu6Ds6nE7X6F
	 HFuTxRggmXWbsKCE2Uve0REMIMO/kZUDT9DS1FpPz18RPk/JPjXFz3Fg4F5VskWHYeK3n
	 +CLLak3xzIytLFgI25fNmxKRk2Kf5UTONnDChcAF+QqW1u4XcSWmb04y7KyGjIkllzcTY
	 t4tz9ih91EXCVJrfgE95g6Dq85kbJ6gRtU+d/z7Xd7+DHefQulDEwE1LMLCqrOu50/S7t
	 KLxmbx4mwlrh1M+/Q2XTG7Oph7SLb5BUT39DqTrvQEgBoMAduKOWGAJV+RJhCCzWECQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IX8EWCUp;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0BE606A322
	for <ocfs2-devel@lists.linux.dev>; Sun,  6 Dec 2026 17:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0BE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IX8EWCUp
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b588e4bd7fso3306781c88.0
        for <ocfs2-devel@lists.linux.dev>; Sun, 06 Dec 2026 09:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577717; x=1797182517; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnrEK8ECh3JXTtZOVEwYEaZS3X24hMvIrxmefAGDXrI=;
        b=IX8EWCUplbQRpU+Li9vOKKDjd3tLiM+egFd/92zsKTfk+uXNlKLa8zZWp5RGQ976YP
         sS0TbXOL6EYYa6qEhS7cPaxYQ/7GTlh0Let6kPVgXdMVbvHgSVjYreIVBuc743xN8OdQ
         YC+pKZuRErwgJZdad7C+BRz94bMI3+vzdc0zdhb3iVyLvSL30CnovS692vchVawNyyPw
         g0W+xNAKuYKYir7JQyW700YRgYJoH/+pPc2DbAG7+1CFfifZ7j0ftXBmNhU1E4vD/pCK
         PHa5kIIIjJmM5W2ENdQi8NGNEEvLE1+dtFlCqoiqYXQAUpbNrWwo7IAdF2CGCIhmvBBr
         9W0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577717; x=1797182517;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnrEK8ECh3JXTtZOVEwYEaZS3X24hMvIrxmefAGDXrI=;
        b=0RWSZ4SbcIMGrxZnJjW7ntXb9PmM7VpXiBxFhVl2nHCKtLmn7k7lmINDQmDgZFE4Ry
         Hr6bQsZBIQuVufYjUjWlCLQuFrftQTdPAYFZFWEJjJ3VmY/Oy9D75rNbZB8WAxNZ/FRZ
         YAWEWfQULKZQ5cAgJdACxHcvIIBOwL9RaiOwh3CHLzox+KuXq33Kmz3nvqd0WSGR3cqV
         fjagSmeI0y9vzwHU2SD+g95DUGgIhQFt2iMpwpVxWUWTmBCYV6/n2rhgKMrfxrVBxiiW
         o70HQOeWgLuKdBsGyJRuIz6fWLWkdv1ehSQ8kcnSJcH/swcewvBdaCiDgni5QCWK2T4y
         ngSg==
X-Forwarded-Encrypted: i=1; AL+hErHX4VowsV7uO97s6gwI10AaTNAX8IVZaK1f4hfE0tlcv7t0xkSLy0S4sOphMSeYp9bcBkUkNlVXHXfzMg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9oHKDIYJmcsnzf7ZmP8KSievsyQgGpdyIy4eD4C5kLnt4xvgND
	aqVRleW/MbNZJrf6VK6L5+xvHxhUpAgbccK17MSrTTEnAlib+sCwwgIyAa7oC43WssyshrEaQsp
	6qUiDkTYOFQ==
X-Received: from dlgo33-n2.prod.google.com ([2002:a05:7022:b1e1:20b0:1b5:cfa0:47ca])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b150:20b0:1b3:a22e:b74d
 with SMTP id a92af1059eb24-1b5d7262f43mr7423116c88.34.1796577716882; Sun, 06
 Dec 2026 09:21:56 -0800 (PST)
Date: Sun,  6 Dec 2026 09:21:51 -0800
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172151.3909847-1-irogers@google.com>
Subject: [PATCH] ocfs2: cluster: Dynamically allocate mlog_kset
From: Ian Rogers <irogers@google.com>
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

mlog_kset is a static struct kset in tristate module ocfs2_nodemanager
whose mlog_ktype lacked a .release callback. When unloading the module
with CONFIG_DEBUG_KOBJECT_RELEASE=y, kobject_delayed_cleanup() can run
after the module text and static storage have been unmapped. Even with
a module-resident release callback waiting on a completion,
free_module() only calls synchronize_rcu() and does not wait for a
preempted kworker to finish returning from module text.

Allocate mlog_kset dynamically with kset_create_and_add() and attach
mlog_default_groups via sysfs_create_groups() using kobj_attribute
(matching o2cb_kset in fs/ocfs2/cluster/sys.c), so final release runs
in built-in lib/kobject.c code.

Fixes: 52fd3d6fea44 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  Based on driver-core-next (commit 45eeed1f8094, queued for v7.5-rc1).
  If this looks good, please let us know whether you prefer to Ack it for
  driver-core-next ahead of v7.5-rc1 or pick it up via the subsystem tree
  after v7.5-rc1.

  An AI coding assistant helped audit teardown/error paths and locking,
  verify Fixes commits, and draft the changelog. Build-tested with
  LLVM=1 (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
  not runtime-tested on hardware.

 fs/ocfs2/cluster/masklog.c | 85 ++++++++++++++++----------------------
 1 file changed, 36 insertions(+), 49 deletions(-)

diff --git a/fs/ocfs2/cluster/masklog.c b/fs/ocfs2/cluster/masklog.c
index 5a30f73d8d67..bd8ce86ebdc5 100644
--- a/fs/ocfs2/cluster/masklog.c
+++ b/fs/ocfs2/cluster/masklog.c
@@ -83,18 +83,31 @@ void __mlog_printk(const u64 *mask, const char *func, int line,
 EXPORT_SYMBOL_GPL(__mlog_printk);
 
 struct mlog_attribute {
-	struct attribute attr;
+	struct kobj_attribute attr;
 	u64 mask;
 };
 
 #define to_mlog_attr(_attr) container_of(_attr, struct mlog_attribute, attr)
 
-#define define_mask(_name) {			\
-	.attr = {				\
-		.name = #_name,			\
-		.mode = S_IRUGO | S_IWUSR,	\
-	},					\
-	.mask = ML_##_name,			\
+static ssize_t mlog_show(struct kobject *obj, struct kobj_attribute *attr,
+			 char *buf)
+{
+	struct mlog_attribute *mlog_attr = to_mlog_attr(attr);
+
+	return mlog_mask_show(mlog_attr->mask, buf);
+}
+
+static ssize_t mlog_store(struct kobject *obj, struct kobj_attribute *attr,
+			  const char *buf, size_t count)
+{
+	struct mlog_attribute *mlog_attr = to_mlog_attr(attr);
+
+	return mlog_mask_store(mlog_attr->mask, buf, count);
+}
+
+#define define_mask(_name) {					\
+	.attr = __ATTR(_name, 0644, mlog_show, mlog_store),	\
+	.mask = ML_##_name,					\
 }
 
 static struct mlog_attribute mlog_attrs[MLOG_MAX_BITS] = {
@@ -123,59 +136,33 @@ static struct mlog_attribute mlog_attrs[MLOG_MAX_BITS] = {
 static struct attribute *mlog_default_attrs[MLOG_MAX_BITS] = {NULL, };
 ATTRIBUTE_GROUPS(mlog_default);
 
-static ssize_t mlog_show(struct kobject *obj, struct attribute *attr,
-			 char *buf)
-{
-	struct mlog_attribute *mlog_attr = to_mlog_attr(attr);
-
-	return mlog_mask_show(mlog_attr->mask, buf);
-}
-
-static ssize_t mlog_store(struct kobject *obj, struct attribute *attr,
-			  const char *buf, size_t count)
-{
-	struct mlog_attribute *mlog_attr = to_mlog_attr(attr);
-
-	return mlog_mask_store(mlog_attr->mask, buf, count);
-}
-
-static const struct sysfs_ops mlog_attr_ops = {
-	.show  = mlog_show,
-	.store = mlog_store,
-};
-
-static struct kobj_type mlog_ktype = {
-	.default_groups = mlog_default_groups,
-	.sysfs_ops      = &mlog_attr_ops,
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): mlog_kset is
-	 * a static struct kset in tristate module ocfs2_nodemanager, and
-	 * mlog_sys_shutdown() calls kset_unregister(); unloading the module
-	 * unmaps the static storage without waiting for final kobject cleanup.
-	 */
-	.release        = NULL,
-};
-
-static struct kset mlog_kset = {
-	.kobj   = {.ktype = &mlog_ktype},
-};
+static struct kset *mlog_kset;
 
 int mlog_sys_init(struct kset *o2cb_kset)
 {
 	int i = 0;
+	int ret;
 
-	while (mlog_attrs[i].attr.mode) {
-		mlog_default_attrs[i] = &mlog_attrs[i].attr;
+	while (mlog_attrs[i].attr.attr.mode) {
+		mlog_default_attrs[i] = &mlog_attrs[i].attr.attr;
 		i++;
 	}
 	mlog_default_attrs[i] = NULL;
 
-	kobject_set_name(&mlog_kset.kobj, "logmask");
-	mlog_kset.kobj.kset = o2cb_kset;
-	return kset_register(&mlog_kset);
+	mlog_kset = kset_create_and_add("logmask", NULL, &o2cb_kset->kobj);
+	if (!mlog_kset)
+		return -ENOMEM;
+
+	ret = sysfs_create_groups(&mlog_kset->kobj, mlog_default_groups);
+	if (ret) {
+		kset_unregister(mlog_kset);
+		mlog_kset = NULL;
+	}
+	return ret;
 }
 
 void mlog_sys_shutdown(void)
 {
-	kset_unregister(&mlog_kset);
+	kset_unregister(mlog_kset);
+	mlog_kset = NULL;
 }

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
prerequisite-patch-id: 1e2cd2b77bef1c236921c67ffb4806ee7cded3b1
-- 
2.56.1.915.g69d5ec7298-goog

