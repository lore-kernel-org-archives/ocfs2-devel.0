Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854170;
	b=hUmr83xFdOx/+KF0lB4QZGDbT7z0+a2YztWfm11eaPtAOzs5k3ZlFSmyIa4uL3VejXhH
	 IGdMCsQ1kR/aSZVpKnjjwwR1wuQPBANd0S6LHG6N9jNOXGFR9cC+E7q/Cd5jERL5MfTeu
	 zpu+4HyiR3ACIPssNhQwM/qpPVX1ciKpRws8Kqx9jHrxtYdijDiHEZjYlQS3s+gbNb+75
	 exFVwS52p7VAJmUrMWdUo7G6QgyGAzimmvqlOPfY8e/QUzgvFEavz0z0MLhFrwa2q2zF/
	 kmBJEyXqzyTr/CbNk/REWfF4ZHHmMF+TTeNxQZMdbt0rtoqtyd9YbXE0XmmawxQ626A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854170;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=XRB9szkCc3+xaApeVLFhi2jwmdHD6SQxNusvnELqLh0=;
	b=ooi0Kzs7X1JrcNxr4AXO65XAFDK/rNKgYf/rFuDzV7WQExEl7DIilSZFASSWINgXU6yG
	 3O3/dzJWjC0cqTr8hqZMfvbGaWnKLdtr5myG8JliKCywz8722MHz+qodw7vqLWnxlGJer
	 yYLTFqzHPyHK4aZGz/p1B038sp6CDXFh05kbUJLvXVhcLjFg++jY9n7V5lrjehs2IFu5q
	 cF6fC1h+g90Mx9Sccon1vT1nYGpS1mIZyBUMDpGNA0ULlMKxz36oPbuuzvCsQ33fSA1Y4
	 GTu/yT6zsj0/jxF8WKfjBMKKhwYAM65R2xWG/oFoEGIUyAtDaQvLEtz1WcZNhRCY8QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b="q2XXro/5";
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA4C606A683
	for <ocfs2-devel@lists.linux.dev>; Mon, 21 Dec 2026 11:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA4C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=q2XXro/5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797854170; x=1829390170;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XRB9szkCc3+xaApeVLFhi2jwmdHD6SQxNusvnELqLh0=;
  b=q2XXro/5A61jUmpOq7pt6Sv+UPZCGZuA6BIY9Bcnqn5M2l9GWUhB0G4Q
   zp/GfeUOVp2yXgcGzCh0v1bxgf6DTCBr+4vvbmgHUCPpiWIINs8peQSsN
   z9KN2Rn06aQ3sgk87hVoi5FmFEXzEIX9wovBBCtC595Z+Op/E+jWGLQtG
   yl+HMLKyvjoTagg0eTDWnI1xtK7MKCkk2d6hO18RfdNC5M7M+aIMYcw5L
   Hwe4E1pJsQkDuwZslbZISWKh+xOKgLUd0B+LCSq86brfyYVWWgPW8AEGr
   Lyk6GfDaPbQ7vftpwpJj48nkSBisNc4z/pkf33UfI09abhPl5tgpB5mgp
   g==;
X-CSE-ConnectionGUID: MwixGYxbTaeX2GUhsX+PXQ==
X-CSE-MsgGUID: wWTFpbnPSpCDVnvUbiEItA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37644677"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 11:56:07 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:3237]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 5b053c34-29d2-45c9-a29a-583b3a3ad874; Mon, 21 Dec 2026 11:56:06 +0000 (UTC)
X-Farcaster-Flow-ID: 5b053c34-29d2-45c9-a29a-583b3a3ad874
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:06 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 11:56:04 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>,
	<linux-mm@kvack.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, "Matthew Wilcox (Oracle)"
	<willy@infradead.org>, Joseph Qi <joseph.qi@linux.alibaba.com>, "Christoph
 Hellwig" <hch@lst.de>, Mark Fasheh <mark@fasheh.com>, Joel Becker
	<jlbec@evilplan.org>, <ocfs2-devel@lists.linux.dev>, Christian Brauner
	<brauner@kernel.org>, Bjoern Doebel <doebel@amazon.de>
Subject: [PATCH 6.6.y 2/6] filemap: Add folio_next_pos()
Date: Mon, 21 Dec 2026 11:55:40 +0000
Message-ID: <20261221115544.3245732-3-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221115544.3245732-1-doebel@amazon.de>
References: <20261221115544.3245732-1-doebel@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: "Matthew Wilcox (Oracle)" <willy@infradead.org>

[ Upstream commit 4511fd86db6f8f94f8aff01044f5c69aa38f81f4 ]

Replace the open-coded implementation in ocfs2 (which loses the top
32 bits on 32-bit architectures) with a helper in pagemap.h.

Fixes: 35edec1d52c0 (ocfs2: update truncate handling of partial clusters)
Signed-off-by: Matthew Wilcox (Oracle) <willy@infradead.org>
Link: https://patch.msgid.link/20251024170822.1427218-2-willy@infradead.org
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: ocfs2-devel@lists.linux.dev
Signed-off-by: Christian Brauner <brauner@kernel.org>
Stable-dep-of: c6c9a4c1c9a1 ("mm: limit pagecache folio refcount when splicing into pipes")

[ Backport to 6.6.y: prerequisite for "mm: limit pagecache folio
  refcount when splicing into pipes" (see Stable-dep-of below); the
  helper takes a non-const folio because 6.6's folio_next_index() has
  no const variant, keeping every commit in this series warning-clean
  on its own. The ocfs2 conversion uses the page-based equivalent
  page_offset(page) + PAGE_SIZE, like the linux-6.12.y backport, as
  6.6's ocfs2 iterates base pages. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 fs/ocfs2/alloc.c        |  2 +-
 include/linux/pagemap.h | 11 +++++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/alloc.c b/fs/ocfs2/alloc.c
index 7e48626dfa9bc..a29a5e0edf4e0 100644
--- a/fs/ocfs2/alloc.c
+++ b/fs/ocfs2/alloc.c
@@ -6878,7 +6878,7 @@ static void ocfs2_zero_cluster_pages(struct inode *inode, loff_t start,
 		ocfs2_map_and_dirty_page(inode, handle, from, to, page, 1,
 					 &phys);
 
-		start = (page->index + 1) << PAGE_SHIFT;
+		start = page_offset(page) + PAGE_SIZE;
 	}
 out:
 	if (pages)
diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 15793a4af9d44..d9abd618f0357 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -809,6 +809,17 @@ static inline pgoff_t folio_next_index(struct folio *folio)
 	return folio->index + folio_nr_pages(folio);
 }
 
+/**
+ * folio_next_pos - Get the file position of the next folio.
+ * @folio: The current folio.
+ *
+ * Return: The position of the folio which follows this folio in the file.
+ */
+static inline loff_t folio_next_pos(struct folio *folio)
+{
+	return (loff_t)folio_next_index(folio) << PAGE_SHIFT;
+}
+
 /**
  * folio_file_page - The page for a particular index.
  * @folio: The folio which contains this index.
-- 
2.50.1

