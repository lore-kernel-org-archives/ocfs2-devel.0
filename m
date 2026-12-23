Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987536;
	b=isBQ0dpTDABRKQmrL64kR8IvogjIKJ4QIj62/Yzb9oD2QPst5P2WlFvn8KCRsqAaF433
	 3MTEqYK41RwqBNhixr3gxjqsdHO0SVnAYHPDroYqtJxFOuRns/1sPmOr9tHUovOzy7SXw
	 K3Z0CGOFLKCzTITYIvOHo7I8pKnlI1jb+3yPsNiFg8yI6UljdELcUtBfNEqaKmEECyraX
	 ZAGLG49f4WjVqCxmezFpxukehgbOHY/9P5sRgLtJ/8LRmSEIItxbDsmbBKGKTktuXsMFT
	 Vav4c1az3cUMrIeNs5ah1REd4S6FSsmD/C+JDL/8zcVXLxjEW+GBA1KscqBlwMlb97g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xOGZCClDy49xfunZQ3NFK4J60kKNCm+8jNnlR7N/ONQ=;
	b=DDcVRu/oA1FroiII+LmSNIclkKZU5XJqHLHKarmB4Bof05HtzTPmBPKLgVhfFQe5aTro
	 jJ/WDUQgCY0bxqKWilv3ot2y9YZdtn7D9860XCiTod9nfbBKlzPnqdQpSEnFzzgbIEDyp
	 yX5ZbYtSzaUpD4CBDKVCKhhoLjFzCcMsB0ABoNzV44VkU5LPwCZ21F8KWzNwpBGwk304X
	 4Fflzi6M2RG75DpnNWNdhtwKYp7E5cUmXG1fLvqNbce7YdwPkZyZ6V4UkihNM40grYR99
	 xZtyuOpNbVAyD0C9vCUPyvucPrB0rSX055wPLYY05sYW9/VZlSM0aSHe+pb1yQzeFYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nOFK05zW;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8071E606A337
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 00:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8071E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nOFK05zW
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1883571c88.1
        for <ocfs2-devel@lists.linux.dev>; Tue, 22 Dec 2026 16:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797987534; x=1798592334; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOGZCClDy49xfunZQ3NFK4J60kKNCm+8jNnlR7N/ONQ=;
        b=nOFK05zWPK+5XXXK6aQS/q36ai377oln2S5z9Th2lMbgKy9/qkKpwX+4TB7EZaBVVA
         O1bQCENrdZHQofFXq4+MyxUR2Zv8w6rAxJhTZuS06kQFxlJzvoYt5Mh2j9JCKKh+W+ZP
         fVWrXvc/say+SwP+p+mUL9/A9HQ5wxPHnHUPC/JWcVhPEMO1Fv5IAUVKAz2+pModI5Ea
         xzQ7Wc+KaFcp91FNM8m7Oehkw6eKb4egV75v/ISFtbH6A58GvtPXIwMKGVzxtaHwQ5+X
         NZ2JzOzRnsm89wBAiJGm7ku3yZXnEQTPDVpwrWEQ0B4WcU/yait2wycgmaNy9eu4l0w6
         Cgtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987534; x=1798592334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOGZCClDy49xfunZQ3NFK4J60kKNCm+8jNnlR7N/ONQ=;
        b=cqEl+FwXJZfajpvvGYJEytIqpsxa9gHvxsUdQ6KlQLLNHhwCf3iuK7bLXfjGn6REp7
         c7Tm8U4W6icbRc0OqL6YQqzkBpAU3PXHT4bFdZC0NWEIbaBzG08gQH6lHYHclbQRJrSc
         sS2jSMGYkQ8XbMzGWKNezkwTObAf7//wPMguz5u86nfSXU5IxTvf/7OflQJvn+UE33zE
         EHhAfHHIxoUEQ1CsNxU7klC9HRLSJYgiT23Jh4yxx7Fkxvkm1jsx579DJWFen6bCvfS2
         UwpABhmX71HYkQqS+O7kYV+hL0ds7JW4QfmhHGAjqNwYgkbTcVhMwOJJv43qippPYkTg
         8Yvg==
X-Gm-Message-State: AB4q+uFgpqmncVtoe4hQ0KmL9Qvff1tvZX5Qkzqobq4RZ7tGwO1FyBxI
	8tdpyFS4Haeptb8OyK+nYi8kncQKOguhn7cGYFlUUJ0M22PkwWjoCUN6lEliqZoFStyv5IbBacG
	vuPYrsQ==
X-Gm-Gg: AZFdTZdi4f5rTkzLtBxi36uA6xHuEVLSIq7fd8/tJfrRsY4pS3QZTmAZO96Km3zkbiW
	Zt99SCggrCyzrNHVL9jDHYPk2pkoDNXAffJyRDprXLUSOvfWiZeOjPz5tVdqrHs+N/29Q6v4jqv
	DOtSUA8BLydZ2UIP2NVYtWWQFSN6RaX2gd7dYazrjvlpPS+6tWThxD64VbfwalFIsF8YSos/XeX
	3vnipn6bS43uLxU2QmySTeHi1+POQ40DQMYUF6f0willJUv7hz+ZZmARuQTC7xHjg9Q05kBPOiy
	6FRBYK09KSUsWeYN6XSRVoFMnlNYY0lCYVoCDF+WZX22l4lhsyqYlQf6w4sD5ATZ3vU6JE4iZ2/
	MzqE7rpKvul20ANOfMSRtQIfd2Fsg1co51uoThJBGcFxkJOKGw8vMJDoB8Vn3sWlmFvCFEzJ+7m
	1+p5FrfK4pZpq1Lt3SxNi/HvDAI6Xih3vhrY2lC26+b04/VtZuXF5wAzV8xDH3mwuyZmO04mIv7
	sX4C506h5MhjVZGcFlK+A6Q+9mDfjIDBzZqvnl8mMIr8PA6lVIiL48JFcJRpcM042LQe/EPPujf
	VA8ca60UavkxSneFTGXvRDDj7tdlWb/O5um9mUrgRqdfWEgpkOYp+gbUff39gqxKsMrcIyj2jOG
	vtIDqGRcWE90=
X-Received: by 2002:a05:7300:f692:b0:38a:ac63:84a with SMTP id 5a478bee46e88-38b27881c71mr5300228eec.30.1797987534407;
        Tue, 22 Dec 2026 16:58:54 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm5279590eec.0.2026.12.22.16.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:58:54 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+a87f9952fe94a8d8@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: bound namelen in dlm_master_requery_handler
Date: Tue, 22 Dec 2026 17:58:51 -0700
Message-ID: <20261223005851.2879646-1-xmei5@asu.edu>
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

dlm_master_requery_handler() reads req->namelen, a u8 that comes straight
off the wire, and uses it as a length over req->name[], which is
O2NM_MAX_NAME_LEN (64) bytes:

	hash = dlm_lockid_hash(req->name, req->namelen);
	res = __dlm_lookup_lockres(dlm, req->name, req->namelen, hash);

Nothing bounds it first, so a node in the domain can set namelen to 255 and
make the receiver read 191 bytes past the end of the array.  req->name sits
at offset 32 of the o2net receive page, a whole alloc_page(), so the read
stays inside the allocation and trips neither a fault nor KASAN.

The protocol maximum is DLM_LOCKID_NAME_MAX, and dlm_do_master_requery()
only ever sends res->lockname.len, which cannot exceed it, so conforming
requery traffic is unaffected.  Reject an oversized name, as the other
o2dlm receive handlers already do; this one is the exception.

Return DLM_LOCK_RES_OWNER_UNKNOWN rather than an error: it is the reply
the handler already gives for a name it does not know, and
dlm_do_master_requery() does BUG_ON(status < 0) on anything other than
-ENOMEM, so returning an error would panic the sender.

Cc: stable@vger.kernel.org
Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Reported-by: co+a87f9952fe94a8d8@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 fs/ocfs2/dlm/dlmrecovery.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
index 7d519e31fcf1..62537172206c 100644
--- a/fs/ocfs2/dlm/dlmrecovery.c
+++ b/fs/ocfs2/dlm/dlmrecovery.c
@@ -1718,6 +1718,13 @@ int dlm_master_requery_handler(struct o2net_msg *msg, u32 len, void *data,
 		return master;
 	}
 
+	if (req->namelen > DLM_LOCKID_NAME_MAX) {
+		mlog(ML_ERROR, "%s: invalid name length %u in master requery\n",
+		     dlm->name, req->namelen);
+		dlm_put(dlm);
+		return master;
+	}
+
 	hash = dlm_lockid_hash(req->name, req->namelen);
 
 	spin_lock(&dlm->spinlock);
-- 
2.43.0

