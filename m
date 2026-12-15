Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314133;
	b=uFwrZZs+i8P5vT93nh1dNtZSQlkaLjc+FcNfDQrfnGfBnfmvFSGpPyMdAIr7qVF2uqXd
	 62dv1GHns5VH34DHUAD0N0hHO5B+aHZbL2aV5jAF+XqNngmO40sSAP26xIrVrdhGoWuHn
	 6oqcKJ1vZ9tHINaOaZJH4UEmB7Sjc+ZgYK3eWO11aJ+AmYUUfcM2uB8gAn6ACTS63QADi
	 cZQciSgqhSiNm2xALu6Av6vowGObE36QPOcgNxAHz/kQDAyx7Fzv58ejFF834xJUOXBH4
	 Oq/Zlwj5YuJ2q4RCnGY+3Pk+5Xur6/hv1bhev3wgulMjDxWNPu2zUE5hvfBcv0XSPRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314133;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=2QniGUY/JnFq7w9WpD7+N1aS399bdr0TjoKENcQ51MQ=;
	b=sK+UwvNf8mjMqRzNUgqSzm4nPmFS7Q3hanRkL9F+sW5qHYamEV59PAQOyR00Fw60gSA0
	 gtAbJbgkfpHduSqhZ5TZhhgR6g151ArDQ2GeeHC/+jKeIyt1Qwrr2XuEu+hUwcoP2uCrA
	 dXXAi8oVOqwlYxIhZBGwg7jsKLGVjpYCmH8vrOtYrGS/BL0KX+ttSnfIrdkINN9gXgI19
	 rAuwiayLL57hXk+a+/V89vYAUV2bDsBXjnQcslE7Nn5qk+MMXTCzrhvrzp1O62KRnqbAj
	 wi1JGnV29K7eYEX2ddMO7PYoEClbT8IetYJg+kqKv5ax1zy1YoXHG50mqGwoAYw69HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=QOOHCz40;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA44606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue, 15 Dec 2026 05:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=QOOHCz40
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797314074;
	bh=2QniGUY/JnFq7w9WpD7+N1aS399bdr0TjoKENcQ51MQ=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=QOOHCz40voUrNAprIASyPnqb5BMPv1ZtMw6yuEuWOlAMXE8NdY70IjRKAeq4t1Mx+
	 6kbrbb2VrtXIyNMVROs+BvSdQCIMcNd1hzkGdWunPrGoJa8ac5BykVEvHQZWGY1Mxu
	 Nm9+DyH1/MdYxD8BgtMYLyT64IYEA2ksQHxQQg1Q=
X-QQ-mid: esmtpgz15t1797314068te7470aeb
X-QQ-Originating-IP: d+Fm/bYbToW+BhV5B8gyXarVcHVtrgyBl6u8uGf59FQ=
Received: from PECI2040 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 15 Dec 2026 13:54:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 14184051384420962586
EX-QQ-RecipientCnt: 8
From: wangyu <wangyu6@uniontech.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wang Yu <wangyu6@uniontech.com>,
	syzbot+69c3bc471900052ecff5@syzkaller.appspotmail.com
Subject: [PATCH v2] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Date: Tue, 15 Dec 2026 13:48:31 +0800
Message-ID: <6B6FE5167A9BCC12+20261215055426.141467-1-wangyu6@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: MJGq/3UMnf82jfQT8rATyZEEk0tooxE8oHEDOSBuOHurn3d5O1ffd46D
	itk8sJTLITk8Pr+40q1dcjP1O6QsAjZk+0ugdnQkXdnq60kjqy6iMdgtGf8HM0RUCVDzySq
	vBdCpZQrWs2ijj7oO0QRb1qU+ehdOdNZNJEqmT1Kr9Sxsn2v5pBWuiu1S4nk636kqseTWqu
	pai779A8muWQgS87Wogo83apPP85h9yu/TvUbJyMS9VQlf6UNdbc5nTMhiXi31V1EBNfSCB
	NMs37xfFPp9I6vcvGoFEaUGU6rmdejtLmNxTLEcfgN2cl2PHc6V2OqB7KsXp9HP+i7zGKmT
	3DXRKDkACSozogWfE1oH9zx8nbDOQphkqFazTNm6biL23R1OJgsv/VWiuJ8I4fV1H8cwAz7
	hWKvmRHErkHYOC/I3YIBykhTj6uRs/m+T1juEeFfOgGjX0lCErCBEEZ3czdVc3k5tDCFLv0
	+lN0TNRhWgBhi1GDurXikX7HPnlBQIFyj8tHYMyiAfZzBDKefGeA5oUdAJbQODkhEG82moQ
	6nf+cMLnl8/ywAML+Ooiq5hXlCDNN02/eJY2BnC1T0T45ozURVgwDzSPYvLeukKFNTcZ0nR
	b8Ac2bwB4O82mhwXUe+BZlPTPo+fR0uuPtpc5VR5d78RVJKGHgAthw80D3QjuhRsQFfxV8G
	4Z7vPFmrUdaug4GeYbiRVzO03g/xxAGOLwygcPE8OCKsJkRJQMl2iJUMiCIc1dSjpziuhmh
	HzBBbhpipXLWm2oj5QYZ66IVT2u3wSqTixhLsIlo5wQJtRlNGBwOn0x7pitXnzB9RrQNNNY
	tg9mhqBS64Cg6ZZtOfVzj+gBA4W+a9mLLpzEAHw6wU/H7kITpVPZfq2biVpRdB4eZ+yolFi
	6MxnvsOqoZlSXBbHDB2v+eoRtEYwBRJkoqs+7jag3SYQ0+4D7T89P7Elb0DMoO4pARfUyP5
	8PELjeR/CTcN8JaTZdmoS6DRTXEd9E2kNSrkzIwuKPFx1CL4v76bU7VPgjGn8A46cCSj4Q/
	q1YX/KW3paRDf+cHg9FTnxltXsrKx4jgx9H56uDtHcx/F0fhrzxMLxhlCqIMl1uqF7ox4E1
	Tk7KZmT8G6E/d3c5CJuqMf33edlzUGURGa4YZSESufT
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

From: Wang Yu <wangyu6@uniontech.com>

ocfs2_duplicate_clusters_by_page() assumes the folio it is about to CoW has
no dirty buffers, and only writes back the page when folio_test_dirty() is
set.  A buffer_head can remain dirty while PG_dirty is clear, because
mark_buffer_dirty() returns early when BH_Dirty is already set without
setting PG_dirty, while writeback may already have cleared PG_dirty in
folio_clear_dirty_for_io().  The existing check therefore misses such dirty
buffers and walk_page_buffers() passes them to ocfs2_clear_cow_buffer(),
which triggers BUG_ON(buffer_dirty(bh)).

Check the buffer_heads in the [from, to) range as well, and mark the folio
dirty with filemap_dirty_folio() so writeback picks it up without dirtying
clean or non-uptodate sibling buffers of a partial folio.

This fixes the following syzbot report:

kernel BUG in ocfs2_clear_cow_buffer

Fixes: 6f70fa519976 ("ocfs2: Add CoW support.")
Reported-by: syzbot+69c3bc471900052ecff5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=69c3bc471900052ecff5
Signed-off-by: Wang Yu <wangyu6@uniontech.com>
---

Changes in v2:
- use filemap_dirty_folio() instead of folio_mark_dirty() so clean or
  !uptodate sibling buffers in a partial folio are not marked dirty
- drop the retry limit and the -EAGAIN failure path, restoring the original
  writeback/retry behaviour and avoiding new mid-operation failure points

Note: syzbot's "#syz test" patch testing is currently disabled
(https://github.com/google/syzkaller/issues/8122), so this change was
validated locally instead:

  base commit: <83f1454877cc>
  - before the patch: the syzbot C reproducer triggers
    kernel BUG in ocfs2_clear_cow_buffer
  - after the patch:  the same reproducer no longer triggers the crash

 fs/ocfs2/refcounttree.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6faa7..c2aab9df26cf 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -3005,10 +3005,45 @@ int ocfs2_duplicate_clusters_by_page(handle_t *handle,
 
 		/*
 		 * In case PAGE_SIZE <= CLUSTER_SIZE, we do not expect a dirty
-		 * page, so write it back.
+		 * page, so write it back.  A dirty buffer_head does not
+		 * necessarily imply folio_test_dirty(): mark_buffer_dirty()
+		 * returns early when BH_Dirty is already set without setting
+		 * PG_dirty again, while writeback may already have cleared
+		 * PG_dirty in folio_clear_dirty_for_io().  Check the buffers
+		 * in [from, to) as well, matching the range walk_page_buffers()
+		 * will pass to ocfs2_clear_cow_buffer().
 		 */
 		if (PAGE_SIZE <= OCFS2_SB(sb)->s_clustersize) {
-			if (folio_test_dirty(folio)) {
+			struct buffer_head *bh, *head = folio_buffers(folio);
+			bool dirty = folio_test_dirty(folio);
+			unsigned int block_start = 0;
+
+			if (head) {
+				bh = head;
+				do {
+					unsigned int block_end =
+						block_start + bh->b_size;
+
+					if (block_end > from && block_start < to &&
+					    buffer_dirty(bh)) {
+						dirty = true;
+						break;
+					}
+					block_start = block_end;
+					bh = bh->b_this_page;
+				} while (bh != head);
+			}
+
+			if (dirty) {
+				/*
+				 * Use filemap_dirty_folio() rather than
+				 * folio_mark_dirty(), which goes through
+				 * block_dirty_folio() and would dirty clean or
+				 * non-uptodate sibling buffers of a partial
+				 * folio.
+				 */
+				if (!folio_test_dirty(folio))
+					filemap_dirty_folio(mapping, folio);
 				folio_unlock(folio);
 				folio_put(folio);
 
-- 
2.50.1

