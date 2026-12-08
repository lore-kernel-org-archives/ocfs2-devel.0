Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.149.199.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732093;
	b=bbFy+lMKCPgqZ5TL103ClD+FPAT1n7gmSzxLUvW3DCv41zcOwgku1156KoCO4/WOFU2d
	 dQqNtiBLouPopiA0hIAKeB2IzKMN9mwKrCtMC2Ej1HxXvPhLG1gc4ktR0uoNRWUKz3Q2L
	 yuXy5SRsbu89yVIRPhmhzz/9KZE2Fcbrkc4c9HvnQ0ztlYWeO5+dtdcUgOMtb+7naCyb3
	 TxeELkqGWJLvvdB8imMs6KquFXP5td3DgCcsUR0Acz9YUK2kcUGvdyaieL3s8dMuE2IRd
	 a9nW+9pJquyDaOeHiEyRKXwVOA4curHhXSObpnsn7A+gXs7xSDVkDenjZu/ue+/B74g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732093;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=H1Mlk08caTb7kwFuGubiZC71oR8N8skmHrlig0B8ZTs=;
	b=CSaCBp3M6eLPIymymUyeNljXTmwCvz/qoaLuNX4hGr/oEQ7NzSbjvZjEORWA8TyTQRlk
	 EnBnjpQwKtXU0zvB4dPijNOt9Pan6gtQ6py35o6Z41faAsIscQ5VVjG39UYRpPO/aMgdx
	 DYZUjMOy6OhqX9IQsrhB2fLlBlmZOWzgm8gTWIS13Ug4lDgWty1KfjDvPMowh1mmsgGGc
	 PUTffL5PIqPi83zMf8Yw24kztquAJnLL3mlDh6IOoMWWSimqcoluJ7nHnPcK5bavlCrGQ
	 ruTmbdVyAGQeUrUJY4r8mU/k3klDn6Cg0U+8P+01C2TUKtMzxKrYfjYS4we/3zJlqiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ispras.ru;
	spf=pass smtp.mailfrom=ispras.ru;
	dkim=pass header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=VNPvYeyA;
	arc=none smtp.remote-ip=83.149.199.84
Received: from mail.ispras.ru (mail.ispras.ru [83.149.199.84])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B3A7606A6A5
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 12:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3A7606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ispras.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ispras.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=VNPvYeyA
Received: from ubuntu-jammy.. (unknown [5.144.68.17])
	by mail.ispras.ru (Postfix) with ESMTPSA id 209D6406E9A7;
	Tue,  8 Dec 2026 12:05:39 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.ispras.ru 209D6406E9A7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ispras.ru;
	s=default; t=1796731539;
	bh=H1Mlk08caTb7kwFuGubiZC71oR8N8skmHrlig0B8ZTs=;
	h=From:To:Cc:Subject:Date:From;
	b=VNPvYeyAxWEHX16Hg8ORfeLuFB1+/jSuJxEl8gAkDFA0dx2FW60sLz5ZpgHl4lhNo
	 sYyVHLovv03meY9G2T/xat2zOoWCfccmQWXDSFxwHSs+dV6RBYeyS+wavNEtoVfj7z
	 i6wLZUQQGovTy5UxwavDBqIoVSXTYAo6EinGaGkk=
From: Dmitry Morgun <d.morgun@ispras.ru>
To: ocfs2-devel@lists.linux.dev
Cc: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com,
	heming.zhao@suse.com,
	lvc-project@linuxtesting.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] ocfs2: fix local allocation validation and recovery errors
Date: Tue,  8 Dec 2026 12:04:56 +0000
Message-Id: <cover.1794867222.git.d.morgun@ispras.ru>
X-Mailer: git-send-email 2.34.1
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

This series fixes an invalid memory write caused by a corrupted
la_size and a related infinite retry loop in node recovery.

The first patch checks la_size before it is used in
ocfs2_clear_local_alloc(). The new checks can return an error during
node recovery, including from ocfs2_begin_local_alloc_recovery().

The existing skip_recovery path leaves the failed node in the
recovery map and immediately retries it. A persistent error can
therefore keep the recovery thread looping indefinitely. The new
validation adds another path to this pre-existing bug.

The second patch stops recovery only when a filesystem error is
recorded during the failed recovery attempt, and returns the saved
error to waiting tasks. It preserves retries for transient failures
after an earlier error has set OCFS2_OSB_ERROR_FS.

The fixes are submitted as a series because they address separate
bugs, but the validation changes expose an additional failure case
that the recovery code needs to handle.

Dmitry Morgun (2):
  ocfs2: validate la_size before ocfs2_clear_local_alloc()
  ocfs2: fix recovery error handling

 fs/ocfs2/dlmglue.c    | 14 ++++++---
 fs/ocfs2/inode.c      | 13 +++++++++
 fs/ocfs2/journal.c    | 68 +++++++++++++++++++++++++++++++++++++------
 fs/ocfs2/journal.h    |  2 +-
 fs/ocfs2/localalloc.c |  9 +++++-
 fs/ocfs2/ocfs2.h      |  7 +++--
 fs/ocfs2/super.c      | 10 ++++++-
 7 files changed, 105 insertions(+), 18 deletions(-)

-- 
2.34.1

