Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321478;
	b=P7PL75SCvBl2lgpj67UVjToL9IoY0/OrlKbXAQwEzUBKqDL97rfVxaDJNY1stN37+yVy
	 Z742idvecku5u+1aOvqBCXtWkln3CcyrzTinY2qWNRxku4aSErDwornzXoZjyiIcQqXW7
	 rC/dsrDUE9VX8yHE5cwAge22twHBpPrsZgwgU+RLRP/sdHQEWhTUxIlJAOBUWX7lSIf2l
	 sBcPE4P6qYHVqHHn8w+KjjdNAtqkHeQoAvR/iogMj4Cl1L3OXkAOKrOFkuWrF0pECA99C
	 nWuQzwjzO4acTyXpYxaaWZYv+Xnpu/MvhSDgQHOP9z7BIZtdVTNGvfD83PICr0x75dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321478;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=HbYPVpvrq14m0jevo57x47j1rmpygoHDNK4uUMB1xow=;
	b=ItK/ggJLtSWnNARwkkVpKIn8GTzVeZ/ZeWgeGoEjQFVQ0hfZUOv0DMv/a2SzuFGx1iNt
	 X+vg0a1YQGx01unJ9mbaMmKAgmNQcT54pPfBJuZBAE6xJqZkecDNW6eWRarBJtSlk5dXc
	 A5vmK5n3StYAwQZFjUDWUafzo4dohvZ5CSILw3nLKi8JvcqJDtIbxGFxsOnp5R2R6QVrg
	 9dIp8dvww5pfSiSIKpdPLECQViZ8IDNUHpzlu5vZ29qSloj0KWquEj0lavHR7DXao1r83
	 qOxeooaKxjoTp+bmWtVjVF5JLVd8mXrExAnMxgYoTL01DsQH5W8wDjKXwWFNI61zUaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6422E606A31D;
	Tue, 15 Dec 2026 07:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6422E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 78A1968D16; Tue, 15 Dec 2026 08:57:46 +0100 (CET)
Date: Tue, 15 Dec 2026 08:57:46 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>,
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev,
	ocfs2-devel@lists.linux.dev
Subject: Re: [PATCH 0/9] fs: don't copy fiemap extents to userspace under
 filesystem locks
Message-ID: <20261215075746.GA26944@lst.de>
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

What tree is this against?  Against both mainline and linux-next
I get git-am failing due to fuzz on the ext4 patch, and then an
outright misapply on the gfs2 one.

