Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452297;
	b=jkEEV0cl+VmTSi/UcpitBevExpzbLGpHA8pIhRp5C3PXO1/rp0xRG28e+v7mOESkLUme
	 R6Dke+ugAba7SrdDLmxNtCHx3amitoaewBT62XE2NWmQLfwXFwxaOVFAI2FG39mGq9e3J
	 x1BP868e56p6A67NcSANXav46NdXqjofDAm1MHbXKw5NTkaaBk3n8/ZPMGrb/uqkQgmLL
	 n4L25uv6JbXqRQ5GwHYiGQ0TGtGkmtBK6hmVZ2zDIckAtFZTbkBneYttz7Y8xQzt/VOZ7
	 Iq3cOEw2oZqSUcB+JP+qQ7RViMHbkTnJ3oIrvS77QByBB9JeRCyl/iBhNAI3Rdnclpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452297;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=pXHKRhBk7Lz28scWBD5r6TGxxNyF+qO3J2GSSpERqp8=;
	b=pJSLX0OvK6AS1cjY7U0TMORSKonTF1nIHc2RPeqqcikuWEEkwus9tXrUMbNVc8TuJPmc
	 pl1mIvZvitlGqpWWZ7p+VuE6B+Au4EBCsAv/pfqUKkqKBjURFxxNO0gHRDfWvaKCYC+3X
	 U2KHLyLBpd/WEBrEWRWG2clpYuSTa2ob8TxQCJalFPHQJTe5L1BKuHk/5G5pt638lgLNj
	 knBdCL32tO2VvaUmKbCVswx8Cmy82CnghGb9Bh9Y1wq1UQD3wai6kzHku7tIEeGe2sPGt
	 lsKOz+EPIRMlodHE0xKuAwKbDbVnYP7ZFL8Q+kKIWoAcuV4g74/ayREuOL/8rGAqNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="ZS7/3pyu";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G3MXLi5I;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E075E606A6A4
	for <ocfs2-devel@lists.linux.dev>; Wed, 16 Dec 2026 20:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E075E606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZS7/3pyu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=G3MXLi5I
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 56FFF130018A
	for <ocfs2-devel@lists.linux.dev>; Wed, 16 Dec 2026 15:18:16 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452295; x=1797455895; bh=pX
	HKRhBk7Lz28scWBD5r6TGxxNyF+qO3J2GSSpERqp8=; b=ZS7/3pyuygLqJEGrSO
	edqw8I4Uz+3Q6sEUBafym/UsJOdQmT9q1FzLy+VPwd/uyXYasN/Rp0RBd+7mdUfh
	N2TjUFofPeujmNcSd6e/4EPGkPIdmaM0ksZv95MvikUyKbu7R5Qbo0OlJRAHeVsk
	QviDou5AZblPj6ZlsEg6J27SgZNWPRMC0As2EK92OZ1w9t2bvsj4TYJG0FyVj1Rm
	wZUFF4tz5xVsssAT+Nh8elVzxg46RdlE2luKbPKZ1VawCO5YQ2EidO2hxfhMbFB2
	DMb0sXfZdKfS1SOc702Lb8G7ggu5JMCSEDjoQ3bU/SGRg8bMTPtvzbCrrxeAdM1D
	F5cg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452295; x=1797455895; bh=pXHKRhBk7Lz28scWBD5r6TGxxNyF
	+qO3J2GSSpERqp8=; b=G3MXLi5IeJy1r5CgaZrtCZ4ny1S5SazwOOc1eMojWJwY
	IaxUqKgeC9xxbhCKbfww9MkEc5zbsvqTOarbIu/sCbxe5DVyP4CfEF9s6C6Tvslq
	yDJV8AtC7SS6ugvaPK6f622MfscM8qYJ7afw9Cwg7H/x3exMQlXP/B8553L22tVF
	H0eOi1X/k+QVNLsLtpZ2DblAQULHYRioiOKfEKkf5PQAHEax7YE9F02O+oJwQo05
	rSp9g0wznSapgRFV6qVNN9nLL7dd4TxQjOTtudreqBYC166dcaV48CNCaR13yv6J
	Ged0uCVhFNyYnAI5DazQc4ieFTK6HEPvPeSYWBnBTg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452295; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PG9jZnMyLWRldmVsQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm1:rsa-sha256:N5zeoVpLcuO5E34DJtRBAey2ymAIP1GeHafVlmuD1mE9Dpx
	ibdQwZOc5HHhhIEnpByz+ZxIQSUWzNkxJ2JLU+jDYBsR21iYWLRcfsDpCwuX8cNF
	dMcjOFzh1OKA/ZLZbC46JcJiR92YO30BgOe6JcdQ1Hl5Yx3HVX3Mf8ggeBsaiPfb
	nUHRr+4+WwGtNxgT2l6O1UBQLZBPr8brVZgOgo4/AZqyaVMjE9asYY21x3kixgvg
	heLmQluHkw2X5R2pFUxYl0mhCcsnryG3lfMbM4ZQAOLU1mMq2dfMHL+zGUPwFIZ5
	3uDEamYy4LS7gRhsyxdzmmJVW6TEYezJo/K2vug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:DBRI8stxkvJVO80OyfK4w1ifazLPYerrbnwu9zRuaW4=:TN+BO122/pQAV35eFh7w/nokF+Oa6xSwEaF8+Vh62LA=;
X-ME-Sender: <xms:BvIia77IgbVtY-6J0dzNV7vJgG1D7o-cWKo3Wy5MWX3X0KGsEeOZ0w>
    <xme:BvIia7sAVJFdFm3D5uvO-jLzwqiuxtNvLxxSR6gP8rDo3Vr31nhkxDIURcIoCEgjD
    fqRMpHbZG7pwOMouPC8V4zWFWHis0-XtBB57kLMsmK-Vit8WqlUJw>
X-ME-Proxy-Cause: dmFkZTGEXO8kGc6Br29jGUdZZ+q0IPYVTJ31O4kjtf0Z1AAX9nSdoai0mtEINa+FM/Ipmn
    nAFgQyQsDO9EXKm9QDdEQIL+NYViKjjvilA1iTNniWM7imGvnNgNOn6JIkHlUJhdjWNL1n
    4mEfbo6CT5az9TPWXPykeYt3xyxKsD2/Vkbo/uPZhvqHrqlUT/EqEc05oiKNYzYHO+SHI/
    CD7DFwff9kWdAXuvGw787l6J88MdOoywATq7+YE4iz9Z9ilm9m1ie+YYn3b8Xr+adlmED/
    xuc0Qf/Gx1lIMUDcMXbrwqoPsipys53q+ow70usurB7s2iY6w52iUrygXSNCwNreJb1CVP
    MWMm0Prkhya05dQ0sHbv9ifBsxf5bFGUe2z+EUGhBrlmGirWEKvocEHJgojMF9tF0HDdCf
    ZVqJdynn9WZRMIzGNCo8jGOaeU9b1bQCdP6zzwh5bROlLcaExpq3o7XCM6X/hgylgvcCKN
    ScnfO5ZfXs03Ipnl+7j1lLXEkbNcFMUdrHQY8snvy1eCr6fs4SiG140EuXJzoUgWQI3VxW
    ACGzgEi2oumuzQWZGVuJmcXv4b8Pn08kPlGVRFSQELGMm8W9cUJsIxFSyVjGP+WPft30BR
    MUQRKbb2PVk6i8z1ldPI4XyacWDhgf/xa8BFre9ozQDQDP1/igHn2CENP4lw
X-ME-Proxy: <xmx:BvIia6ptDQm6ra0F4tFXO2jVQAnJ9lSSx4Y2Fv8IctrjeaYsXOMkQw>
    <xmx:BvIia7NNqqLW9TESvLht0lrLGuIjLwjQlQ54MfP4zfH9JcCp2Oc1tA>
    <xmx:BvIiay28c6Z6Met0YzkiShUNOFk0q8nTRhsEyUwC7G9GUG7fPesL3w>
    <xmx:BvIia6BCYGdQky5L3Q6Z-eMkCUeOIcKAqh5zaEbtCFA066FOWnDUMA>
    <xmx:B_Iia_KVusurCuUeFM7y3tuLribebi_VMF7Jmo6XEEYbrfTuijNfyHI0>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 0E2EEB6006E; Wed, 16 Dec 2026 15:18:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AiYjveeDp0sN
Date: Wed, 16 Dec 2026 15:17:46 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Joseph Qi" <joseph.qi@linux.alibaba.com>,
 "Mark Fasheh" <mark@fasheh.com>, "Joel Becker" <jlbec@evilplan.org>
Cc: "Heming Zhao" <heming.zhao@suse.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-ocfs2-acl-size-v1-1-e80723f82779@bacik.io>
Subject: [PATCH] ocfs2: use the on-disk size of an ACL entry
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

ocfs2_acl_from_xattr() and ocfs2_acl_to_xattr() use sizeof(struct
posix_acl_entry) for the entries in the xattr, but that's the in-memory
struct.  It only works because both are 8 bytes, and breaks if somebody
makes kuid_t bigger.

Use struct ocfs2_acl_entry instead.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/ocfs2/acl.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/acl.c b/fs/ocfs2/acl.c
index 801a2f56ad08c..95bae30a3c30b 100644
--- a/fs/ocfs2/acl.c
+++ b/fs/ocfs2/acl.c
@@ -38,10 +38,10 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
 
 	if (!value)
 		return NULL;
-	if (size < sizeof(struct posix_acl_entry))
+	if (size < sizeof(struct ocfs2_acl_entry))
 		return ERR_PTR(-EINVAL);
 
-	count = size / sizeof(struct posix_acl_entry);
+	count = size / sizeof(struct ocfs2_acl_entry);
 
 	acl = posix_acl_alloc(count, GFP_NOFS);
 	if (!acl)
@@ -66,7 +66,7 @@ static struct posix_acl *ocfs2_acl_from_xattr(const void *value, size_t size)
 		default:
 			break;
 		}
-		value += sizeof(struct posix_acl_entry);
+		value += sizeof(struct ocfs2_acl_entry);
 
 	}
 	return acl;
@@ -81,7 +81,7 @@ static void *ocfs2_acl_to_xattr(const struct posix_acl *acl, size_t *size)
 	char *ocfs2_acl;
 	size_t n;
 
-	*size = acl->a_count * sizeof(struct posix_acl_entry);
+	*size = acl->a_count * sizeof(struct ocfs2_acl_entry);
 
 	ocfs2_acl = kmalloc(*size, GFP_NOFS);
 	if (!ocfs2_acl)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-ocfs2-acl-size-1c9b1ed8084c
