package team.ui
{
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.facade.Facade;
   import team.events.TeamEvent;
   import team.events.TeamListPanelEvent;
   import team.events.TeamMemberListEvent;
   import team.mediator.TeamMediator;
   import team.proxy.MemberModel;
   import team.proxy.TeamModel;
   import util.Globalization;
   
   public class TeamWindow extends PopUpWindow
   {
      
      private static var n:int;
      
      private var _team_limit_des:Array = [Globalization.getString("teamModule.1"),Globalization.getString("teamModule.2"),Globalization.getString("teamModule.3")];
      
      private var _iconItemId1:String;
      
      private var _iconItemId2:String;
      
      private var _itemArr:Array;
      
      private var _copyTeam:CopyTeam;
      
      private var _fallCurPage:int;
      
      private var _fallTotalPage:int;
      
      public var ui:TeamUI = null;
      
      private var linkEvent:TextEvent;
      
      private const showCount:uint = 4;
      
      private var _time:int;
      
      public function TeamWindow()
      {
         super(790,440);
         this.isLive = false;
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.alpha = 0;
         this.initUI();
         this.setTitleImageData(UIManager.getUISkin("title_team").bitmapData);
         Facade.getInstance().registerMediator(new TeamMediator(this));
      }
      
      override public function set alpha(param1:Number) : void
      {
         super.alpha = param1;
      }
      
      public function resetUI() : void
      {
         this.initCtrlTeams();
         this.showNoJoinCreateUIs();
      }
      
      private function isJoinGuild() : Boolean
      {
         return MainData.getInstance().userData.guild_id != 0;
      }
      
      private function isJoinGroup() : Boolean
      {
         return MainData.getInstance().userData.group_id != 0;
      }
      
      public function setCopyTeamInfo(param1:int) : void
      {
         var _loc6_:Number = NaN;
         this._copyTeam = CopyManager.getCopyTeam(param1);
         this.ui.ctcArmyName.lblContent.text = this._copyTeam.battleName;
         this.ui.ctcArmyLevel.lblContent.text = this._copyTeam.level.toString();
         this.ui.ctcArmyNum.lblContent.text = this._copyTeam.armyNum.toString();
         this.ui.ctcMaxWin.lblContent.text = this._copyTeam.maxWin.toString();
         this.ui.ctcMemberNum.lblContent.text = this._copyTeam.teamNumDes;
         this.ui.lblMaxMemberNum.text = "/" + this._copyTeam.maxPlayerNum.toString();
         this.ui.lblJingYan.text = this._copyTeam.originalExp.toString();
         this.ui.lblYueLi.text = this._copyTeam.originalExperience.toString();
         var _loc2_:Array = this._copyTeam.teamLimit;
         var _loc3_:uint = _loc2_.length;
         var _loc4_:Array = [];
         var _loc5_:uint = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = uint(uint(_loc2_[_loc5_]) - 1);
            if(!(_loc6_ == 2 && !this.isJoinGuild()))
            {
               if(!(_loc6_ == 1 && !this.isJoinGroup()))
               {
                  _loc4_.push({
                     "lbl":this._team_limit_des[uint(_loc2_[_loc5_]) - 1],
                     "value":_loc2_[_loc5_]
                  });
               }
            }
            _loc5_++;
         }
         this.ui.cbLimit.bind(_loc4_);
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            this.ui.slots[_loc5_].visible = false;
            _loc5_++;
         }
         if(this._copyTeam.fallItemIds)
         {
            _loc3_ = uint(this._copyTeam.fallItemIds.length);
            this.ui.arrowLeft.visible = false;
            this.ui.arrowRight.visible = false;
            this._fallCurPage = 1;
            this._fallTotalPage = Math.ceil(_loc3_ / 3);
            if(this._fallTotalPage > 1)
            {
               this.ui.arrowRight.visible = true;
            }
            _loc5_ = 0;
            while(_loc5_ < 3)
            {
               this.ui.slotTemps[_loc5_].tempID = int(this._copyTeam.fallItemIds[_loc5_]);
               if(this.ui.slotTemps[_loc5_].tempID != 0)
               {
                  this.ui.slots[_loc5_].setItem(this.ui.slotTemps[_loc5_],false,false,false,false);
                  this.ui.slots[_loc5_].visible = true;
               }
               _loc5_++;
            }
         }
         this.ui.btnShout.addEventListener(MouseEvent.CLICK,this.onShoutClick);
      }
      
      private function onShoutClick(param1:MouseEvent) : void
      {
         dispatchEvent(new TeamEvent(TeamEvent.SHOUT));
      }
      
      private function initUI() : void
      {
         var _loc1_:CtrlTeam = null;
         var _loc2_:CtrlMember = null;
         this.ui = new TeamUI();
         this.ui.btnReturn.addEventListener(MouseEvent.CLICK,this.onBtnReturnClick);
         this.ui.btnDismiss.addEventListener(MouseEvent.CLICK,this.onBtnDismissClickHandle);
         this.ui.btnQuit.addEventListener(MouseEvent.CLICK,this.onBtnQuitClickHandle);
         this.ui.btnCreat.addEventListener(MouseEvent.CLICK,this.onBtnCreateClickHandle);
         this.ui.pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this.ui.ckbAutoStartSet.addEventListener(MouseEvent.CLICK,this.onCboxAutoStartClickHandle);
         this.ui.btnStart.addEventListener(MouseEvent.CLICK,this.onBtnStartClickHandle);
         this.ui.btnCreatRobot.addEventListener(MouseEvent.CLICK,this.onCreatRobot);
         this.ui.arrowLeft.addEventListener(MouseEvent.CLICK,this.onLeftArrowHandler);
         this.ui.arrowRight.addEventListener(MouseEvent.CLICK,this.onRightArrowHandler);
         addChild(this.ui);
         for each(_loc1_ in this.ui.ctrlTeams)
         {
            _loc1_.btnJoin.addEventListener(MouseEvent.CLICK,this.onJoinClick);
            _loc1_.addEventListener(MouseEvent.DOUBLE_CLICK,this.onDoubleClick);
         }
         for each(_loc2_ in this.ui.ctrlMembers)
         {
            _loc2_.btnKick.addEventListener(MouseEvent.CLICK,this.onKickClick);
            _loc2_.btnUp.addEventListener(MouseEvent.CLICK,this.onUpClick);
            _loc2_.btnDown.addEventListener(MouseEvent.CLICK,this.onDownClick);
            _loc2_.lblName.addEventListener(TextEvent.LINK,this.onLink);
            _loc2_.lblName.addEventListener(MouseEvent.CLICK,this.onMemberNameClick);
         }
      }
      
      private function onLeftArrowHandler(param1:MouseEvent) : void
      {
         if(this._fallTotalPage == 1)
         {
            return;
         }
         --this._fallCurPage;
         if(this._fallCurPage > 1)
         {
            this._fallCurPage;
         }
         this.ui.arrowLeft.visible = true;
         this.ui.arrowRight.visible = true;
         if(this._fallCurPage == 1)
         {
            this.ui.arrowLeft.visible = false;
         }
         this.switchArrow();
      }
      
      private function onRightArrowHandler(param1:MouseEvent) : void
      {
         if(this._fallTotalPage == 1)
         {
            return;
         }
         ++this._fallCurPage;
         if(this._fallCurPage >= this._fallTotalPage)
         {
            this._fallTotalPage;
         }
         else
         {
            this._fallCurPage;
         }
         this.ui.arrowLeft.visible = true;
         this.ui.arrowRight.visible = true;
         if(this._fallCurPage == this._fallTotalPage)
         {
            this.ui.arrowRight.visible = false;
         }
         this.switchArrow();
      }
      
      private function switchArrow() : void
      {
         var _loc1_:int = (this._fallCurPage - 1) * 3;
         var _loc2_:int = this._fallCurPage * 3;
         var _loc3_:int = int(this._copyTeam.fallItemIds.length);
         var _loc4_:int = _loc1_;
         while(_loc4_ < _loc2_)
         {
            if(_loc4_ >= _loc3_)
            {
               this.ui.slots[_loc4_ % 3].visible = false;
            }
            else
            {
               this.ui.slots[_loc4_ % 3].visible = true;
               this.ui.slotTemps[_loc4_ % 3].tempID = this._copyTeam.fallItemIds[_loc4_];
               this.ui.slots[_loc4_ % 3].setItem(this.ui.slotTemps[_loc4_ % 3],false,false,false,false);
            }
            _loc4_++;
         }
      }
      
      private function onCreatRobot(param1:MouseEvent) : void
      {
         if(this._time)
         {
            dispatchEvent(new TeamEvent(TeamEvent.CREAT_ROBOT));
         }
         else
         {
            dispatchEvent(new TeamEvent(TeamEvent.NO_TIMES));
         }
      }
      
      private function onBtnReturnClick(param1:MouseEvent) : void
      {
         dispatchEvent(new TeamEvent(TeamEvent.BACK));
      }
      
      private function onDoubleClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlTeam = null;
         if(this._time)
         {
            _loc2_ = param1.target as CtrlTeam;
            dispatchEvent(new TeamEvent(TeamEvent.JOIN,_loc2_.teamId));
         }
         else
         {
            dispatchEvent(new TeamEvent(TeamEvent.NO_TIMES));
         }
      }
      
      private function onMemberNameClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         if(this.linkEvent)
         {
            _loc2_ = int(this.linkEvent.text);
            _loc3_ = (param1.currentTarget as Label).htmlText;
            _loc3_ = _loc3_.replace(/<[^>]+>/gi,"");
            UserBaseInfoGroup.instance.addUserBaseInfo(_loc2_,_loc3_);
            MenuInfo.show(this.stage.mouseX,this.stage.mouseY,_loc2_);
            this.linkEvent = null;
         }
      }
      
      private function onLink(param1:TextEvent) : void
      {
         this.linkEvent = param1;
      }
      
      private function onDownClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlMember = (param1.target as Button).parent as CtrlMember;
         dispatchEvent(new TeamEvent(TeamEvent.MEMBER_ORDER_CHANGE,-1,false,-1,_loc2_.order,_loc2_.order + 1));
      }
      
      private function onUpClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlMember = (param1.target as Button).parent as CtrlMember;
         dispatchEvent(new TeamEvent(TeamEvent.MEMBER_ORDER_CHANGE,-1,false,-1,_loc2_.order,_loc2_.order - 1));
      }
      
      private function onKickClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlMember = (param1.target as Button).parent as CtrlMember;
         dispatchEvent(new TeamEvent(TeamEvent.KICKOUT,-1,false,_loc2_.uid));
      }
      
      private function onJoinClick(param1:MouseEvent) : void
      {
         var _loc2_:CtrlTeam = null;
         if(this._time)
         {
            _loc2_ = (param1.target as Button).parent as CtrlTeam;
            dispatchEvent(new TeamEvent(TeamEvent.JOIN,_loc2_.teamId));
         }
         else
         {
            dispatchEvent(new TeamEvent(TeamEvent.NO_TIMES));
         }
      }
      
      private function getPageCount(param1:uint) : uint
      {
         if(param1 == 0)
         {
            return 1;
         }
         var _loc2_:int = int(param1 / this.showCount);
         return param1 % this.showCount == 0 ? uint(_loc2_) : uint(_loc2_ + 1);
      }
      
      private function setCurrentPageIndex(param1:uint) : void
      {
         if(this.ui.pageNav.currentPage > param1)
         {
            this.ui.pageNav.currentPage = param1;
         }
      }
      
      public function showNoJoinCreateUIs() : void
      {
         var _loc1_:CtrlMember = null;
         this.ui.lblLimit.visible = true;
         this.ui.cbLimit.visible = true;
         this.ui.btnCreat.visible = true;
         this.ui.btnCreatRobot.visible = true;
         this.ui.infoLb.visible = true;
         this.ui.perDay.visible = true;
         this.ui.time_1.visible = true;
         this.ui.time_2.visible = true;
         this.ui.ckbAutoStartPrev.visible = true;
         this.ui.ckbAutoStartSet.visible = false;
         this.ui.ckbAutoStartShow.visible = false;
         this.ui.ckbAutoStartPrev.isCheck = false;
         this.ui.btnInvitFriends.visible = false;
         this.ui.fightForceIcon.visible = false;
         this.ui.btnStart.visible = false;
         this.ui.dangqianduiwurenwu.visible = false;
         this.ui.lblMaxMemberNum.visible = false;
         this.ui.lblTempMemberNum.visible = false;
         this.ui.btnShout.visible = false;
         for each(_loc1_ in this.ui.ctrlMembers)
         {
            _loc1_.visible = false;
         }
         this.ui.btnStart.visible = false;
         this.ui.btnQuit.visible = false;
         this.ui.btnDismiss.visible = false;
      }
      
      public function showCreatedUIs(param1:Boolean = true, param2:Boolean = false) : void
      {
         this.ui.lblLimit.visible = false;
         this.ui.cbLimit.visible = false;
         this.ui.btnCreat.visible = false;
         this.ui.btnCreatRobot.visible = false;
         this.ui.infoLb.visible = false;
         this.ui.perDay.visible = false;
         this.ui.time_1.visible = false;
         this.ui.time_2.visible = false;
         this.ui.ckbAutoStartPrev.visible = false;
         this.ui.ckbAutoStartSet.visible = !param2;
         this.ui.ckbAutoStartShow.visible = false;
         this.ui.btnInvitFriends.visible = param2;
         this.ui.lblTempMemberNum.visible = true;
         this.ui.btnShout.visible = param1 && !param2;
         this.ui.dangqianduiwurenwu.visible = true;
         this.ui.lblMaxMemberNum.visible = true;
         this.ui.lblTempMemberNum.visible = true;
         this.ui.btnQuit.visible = false;
         this.ui.btnDismiss.visible = true;
         this.ui.fightForceIcon.visible = true;
         this.ui.btnStart.visible = true;
         this.ui.btnStart.y = param2 ? 309 : 339;
      }
      
      public function showJoinedUIs() : void
      {
         this.ui.lblLimit.visible = false;
         this.ui.cbLimit.visible = false;
         this.ui.btnCreat.visible = false;
         this.ui.btnCreatRobot.visible = false;
         this.ui.infoLb.visible = false;
         this.ui.perDay.visible = false;
         this.ui.time_1.visible = false;
         this.ui.time_2.visible = false;
         this.ui.ckbAutoStartPrev.visible = false;
         this.ui.ckbAutoStartSet.visible = false;
         this.ui.ckbAutoStartShow.visible = true;
         this.ui.btnInvitFriends.visible = false;
         this.ui.fightForceIcon.visible = false;
         this.ui.btnStart.visible = false;
         this.ui.dangqianduiwurenwu.visible = true;
         this.ui.lblMaxMemberNum.visible = true;
         this.ui.lblTempMemberNum.visible = true;
         this.ui.btnShout.visible = false;
         this.ui.btnStart.visible = false;
         this.ui.btnQuit.visible = true;
         this.ui.btnDismiss.visible = false;
      }
      
      private function initCtrlTeams() : void
      {
         var _loc2_:CtrlTeam = null;
         var _loc1_:Array = this.ui.ctrlTeams;
         for each(_loc2_ in _loc1_)
         {
            _loc2_.visible = false;
            _loc2_.lbl_yijiaru.visible = false;
            _loc2_.btnJoin.visible = true;
         }
      }
      
      public function setTeamListInfo(param1:Vector.<TeamModel>, param2:int) : void
      {
         var _loc7_:CtrlTeam = null;
         var _loc8_:TeamModel = null;
         var _loc3_:uint = this.getPageCount(param1.length);
         this.ui.pageNav.totalPage = _loc3_;
         this.setCurrentPageIndex(_loc3_);
         var _loc4_:uint = (this.ui.pageNav.currentPage - 1) * this.showCount;
         var _loc5_:uint = param1.length;
         var _loc6_:uint = _loc4_ + this.showCount;
         _loc6_ = _loc6_ > _loc5_ ? _loc5_ : _loc6_;
         var _loc9_:uint = 0;
         this.initCtrlTeams();
         var _loc10_:Boolean = false;
         var _loc11_:uint = _loc4_;
         while(_loc11_ < _loc6_)
         {
            _loc8_ = param1[_loc11_];
            _loc7_ = this.ui.ctrlTeams[_loc9_];
            _loc7_.lblName.text = StringUtil.substitute(Globalization.getString("teamModule.6"),_loc8_.members[0].uname);
            _loc7_.teamId = _loc8_.members[0].uid;
            _loc7_.lblMemberNum.text = _loc8_.members.length + "/" + this._copyTeam.maxPlayerNum;
            _loc7_.visible = true;
            switch(_loc8_.limitType)
            {
               case 1:
                  _loc7_.lblLimit.text = Globalization.getString("teamModule.1");
                  break;
               case 2:
                  _loc7_.lblLimit.text = UrlManager.getGroupByID(_loc8_.groupId);
                  break;
               case 3:
                  _loc7_.lblLimit.text = _loc8_.guildName;
                  break;
               case 4:
                  _loc7_.lblLimit.text = Globalization.getString("copy.90");
            }
            if(_loc8_.limitType - 1 == 1)
            {
               _loc7_.lblLimit.text = UrlManager.getGroupByID(_loc8_.groupId);
            }
            if(_loc8_.limitType - 1 == 2)
            {
               _loc7_.lblLimit.text = _loc8_.guildName;
            }
            if(param2 == _loc7_.teamId)
            {
               _loc7_.lbl_yijiaru.visible = true;
               _loc7_.btnJoin.visible = false;
            }
            _loc9_++;
            _loc11_++;
         }
      }
      
      public function setMemberList(param1:Vector.<MemberModel>, param2:Boolean = false, param3:Boolean = true) : void
      {
         var _loc5_:CtrlMember = null;
         var _loc4_:int = int(this.ui.ctrlMembers.length);
         var _loc6_:int = 1;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = this.ui.ctrlMembers[_loc6_];
            _loc5_.visible = false;
            _loc5_.btnDown.visible = this.ui.ctrlMembers[_loc6_].btnUp.visible = true;
            _loc6_++;
         }
         var _loc7_:int = int(param1.length);
         this.ui.lblTempMemberNum.text = _loc7_.toString();
         _loc6_ = 1;
         while(_loc6_ < _loc7_)
         {
            _loc5_ = this.ui.ctrlMembers[_loc6_];
            if(!param2)
            {
               _loc5_.btnDown.visible = _loc5_.btnUp.visible = _loc5_.btnKick.visible = false;
            }
            else
            {
               _loc5_.btnDown.visible = _loc5_.btnUp.visible = true;
               _loc5_.btnKick.visible = param3;
            }
            if(_loc6_ == _loc7_ - 1)
            {
               _loc5_.btnDown.visible = false;
            }
            if(_loc6_ == 1)
            {
               _loc5_.btnUp.visible = false;
            }
            _loc5_.lblLevel.text = "Lv." + param1[_loc6_].level.toString();
            _loc5_.fightforce.text = param1[_loc6_].fightforce.toString();
            _loc5_.uid = param1[_loc6_].uid;
            if(_loc5_.uid == MainData.getInstance().userData.uid)
            {
               _loc5_.lblName.htmlText = param1[_loc6_].uname;
            }
            else
            {
               _loc5_.lblName.htmlText = StringUtil.substitute("<a href=\'event:{0}\'>{1}</a>",param1[_loc6_].uid,param1[_loc6_].uname);
            }
            if(param1[_loc6_].sex == 1)
            {
               _loc5_.showBoy();
            }
            else
            {
               _loc5_.showGirl();
            }
            _loc5_.visible = true;
            _loc6_++;
         }
         if(_loc7_ == 2)
         {
            _loc5_.btnDown.visible = _loc5_.btnUp.visible = false;
         }
      }
      
      public function changeMember(param1:uint, param2:uint) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:uint = 0;
         var _loc8_:CtrlMember = this.ui.ctrlMembers[param1];
         var _loc9_:CtrlMember = this.ui.ctrlMembers[param2];
         _loc4_ = _loc8_.lblLevel.text;
         _loc3_ = _loc8_.lblName.text;
         _loc5_ = _loc8_.fightforce.text;
         _loc6_ = _loc8_.uid;
         _loc7_ = _loc8_.headIcoState;
         _loc8_.lblLevel.text = _loc9_.lblLevel.text;
         _loc8_.lblName.text = _loc9_.lblName.text;
         _loc8_.fightforce.text = _loc9_.fightforce.text;
         _loc8_.uid = _loc9_.uid;
         _loc8_.showHeadIcoByState(_loc9_.headIcoState);
         _loc9_.lblLevel.text = _loc4_;
         _loc9_.lblName.text = _loc3_;
         _loc9_.fightforce.text = _loc5_;
         _loc9_.uid = _loc6_;
         _loc9_.showHeadIcoByState(_loc7_);
      }
      
      private function onBtnStartClickHandle(param1:MouseEvent) : void
      {
         dispatchEvent(new TeamEvent(TeamEvent.START));
      }
      
      private function onMemberSelectedHandle(param1:TeamMemberListEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onCboxAutoStartClickHandle(param1:MouseEvent) : void
      {
         dispatchEvent(new TeamEvent(TeamEvent.SETAUTOSTART,-1,this.ui.ckbAutoStartSet.isCheck));
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onBtnDismissClickHandle(param1:MouseEvent) : void
      {
         dispatchEvent(new TeamEvent(TeamEvent.DISMISS));
      }
      
      private function onBtnCreateClickHandle(param1:MouseEvent) : void
      {
         if(this._time)
         {
            dispatchEvent(new TeamEvent(TeamEvent.CREATE,-1,this.ui.ckbAutoStartPrev.isCheck));
         }
         else
         {
            dispatchEvent(new TeamEvent(TeamEvent.NO_TIMES));
         }
      }
      
      private function onBtnQuitClickHandle(param1:MouseEvent) : void
      {
         dispatchEvent(new TeamEvent(TeamEvent.QUIT));
      }
      
      private function onTeamListSelectedHandle(param1:TeamListPanelEvent) : void
      {
         dispatchEvent(param1);
      }
      
      private function onTeamListCancelSelectHandle(param1:TeamListPanelEvent) : void
      {
         dispatchEvent(param1);
      }
      
      override public function close() : void
      {
         dispatchEvent(new TeamEvent(TeamEvent.LEAVE));
         super.close();
      }
      
      override public function show(param1:Object) : void
      {
         var text2:String;
         var data:Object = param1;
         super.show(data);
         this._time = data.current;
         this.ui.jinrishengyuzuduicishu.text = data.isActivity ? Globalization.getString("teamModule.50") : Globalization.getString("teamModule.51");
         text2 = data.isActivity ? data.max : XmlManager.topLimit.elements().(@id == 9)[0].@topLimit;
         this.ui.lblResidue.text = data.current + "/" + text2;
         this.ui.dayAdd.visible = !data.isActivity;
         this.ui.dayAdd.text = StringUtil.substitute(Globalization.getString("copy.92"),data.max);
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TeamMediator.NAME);
         super.dispose();
      }
   }
}

