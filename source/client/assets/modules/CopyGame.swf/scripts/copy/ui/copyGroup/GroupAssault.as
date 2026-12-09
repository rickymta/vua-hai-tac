package copy.ui.copyGroup
{
   import copy.config.CopyConfig;
   import copy.events.EliteCopyEvent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextFormat;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GroupAssault extends UISprite
   {
      
      public static const GROUP_LIST_MAX:int = 6;
      
      private var _listContainer:Sprite;
      
      private var _listBg:UISkin;
      
      private var _listTitle:Label;
      
      public var groupListCon:Sprite;
      
      public var groupListArr:Array = [];
      
      private var _groupSuspensionUI:CopySuspensionUI;
      
      private var _pageBtn:PageNavigator;
      
      private var surplusNumLabel:Label;
      
      public var surplusNum:Label;
      
      public var dayAdd:Label;
      
      private var _groupDescContainer:Sprite;
      
      private var _groupDescBg:UISkin;
      
      private var _descTitleLabel:Label;
      
      public var descLabel:Label;
      
      private var _latelyPassContainer:Sprite;
      
      private var _latelyPassBg:UISkin;
      
      private var _latelyPassTitle:Label;
      
      private var _lineVer1:UISkin;
      
      private var _lineVer2:UISkin;
      
      private var _titlePass:LatelyPassUI;
      
      public var latelyPassArr:Array = [];
      
      private var _awardContainer:Sprite;
      
      private var _awardBg:UISkin;
      
      private var _awardIcon:UISkin;
      
      public var bellyLabel:AwardLabelUI;
      
      public var stoneLabel:AwardLabelUI;
      
      public var renownLabel:AwardLabelUI;
      
      public var expLabel:AwardLabelUI;
      
      public var itemArr:Array = [];
      
      public var enterBtn:ImgButton;
      
      public var goldPassBtn:ImgButton;
      
      private var _curPage:int = 1;
      
      private var _groupList:Array;
      
      private var _canChallengeList:Array;
      
      private var _canGoldPassList:Array;
      
      public var _selGroupUI:GroupUI;
      
      private var _selGroupUIId:int;
      
      private var _curListIds:Array = [];
      
      private var _canGoldPass:Boolean;
      
      private var _goldPassLabel:Label;
      
      private var _goldIcon:UISkin;
      
      private var _goldPassDecLabel:Label;
      
      public function GroupAssault()
      {
         var _loc6_:GroupUI = null;
         var _loc7_:LatelyPassUI = null;
         var _loc8_:GetItemDescUI = null;
         super();
         this._listContainer = new Sprite();
         this.addChild(this._listContainer);
         this._listBg = UIManager.getUISkin("pane_bg");
         this._listBg.width = 490;
         this._listBg.height = 300;
         this._listContainer.addChild(this._listBg);
         this._listTitle = new Label(Globalization.getString("copy.57"),TextFormatLib.format_0xEBCE82_12px_center,null,true);
         this._listTitle.y = 1;
         this._listTitle.autoSize = "center";
         this._listTitle.width = this._listBg.width;
         this._listContainer.addChild(this._listTitle);
         this.groupListCon = new Sprite();
         this.groupListCon.x = 14;
         this.groupListCon.y = 30;
         this._listContainer.addChild(this.groupListCon);
         var _loc1_:int = 0;
         while(_loc1_ < GROUP_LIST_MAX)
         {
            _loc6_ = new GroupUI();
            _loc6_.x = _loc1_ % 3 * 160;
            _loc6_.y = int(_loc1_ / 3) * 121;
            this.groupListArr.push(_loc6_);
            _loc1_++;
         }
         this._groupSuspensionUI = new CopySuspensionUI();
         this._groupSuspensionUI.visible = false;
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 180;
         this._pageBtn.y = 270;
         this._listContainer.addChild(this._pageBtn);
         this.dayAdd = addChild(new Label("",TextFormatLib.format_0xFFB932_14px_songti)) as Label;
         this.dayAdd.x = 550;
         this.dayAdd.y = 400;
         this.surplusNumLabel = new Label(Globalization.getString("copy.91"),TextFormatLib.format_0xFFB932_14px_songti);
         this.surplusNumLabel.x = this._pageBtn.x + this._pageBtn.width + 20;
         this.surplusNumLabel.y = this._pageBtn.y;
         this._listContainer.addChild(this.surplusNumLabel);
         this.surplusNum = new Label("",TextFormatLib.format_0xFFFFFF_18px_verdana);
         this.surplusNum.x = this.surplusNumLabel.x + this.surplusNumLabel.width;
         this.surplusNum.y = this.surplusNumLabel.y - 4;
         this._listContainer.addChild(this.surplusNum);
         this._listContainer.addChild(this._groupSuspensionUI);
         this._groupDescContainer = new Sprite();
         this._groupDescContainer.x = this._listContainer.width + 4;
         this.addChildAt(this._groupDescContainer,0);
         this._groupDescBg = UIManager.getUISkin("pane_bg");
         this._groupDescBg.width = 184;
         this._groupDescBg.height = 134;
         this._groupDescContainer.addChild(this._groupDescBg);
         this._descTitleLabel = new Label(Globalization.getString("copy.59"),TextFormatLib.format_0xEBCE82_12px_center,null,true);
         this._descTitleLabel.y = 1;
         this._descTitleLabel.autoSize = "center";
         this._descTitleLabel.width = this._groupDescBg.width;
         this._groupDescContainer.addChild(this._descTitleLabel);
         this.descLabel = new Label("",TextFormatLib.format_0xFFED89_12px);
         this.descLabel.wordWrap = true;
         this.descLabel.x = 10;
         this.descLabel.y = this._descTitleLabel.y + this._descTitleLabel.height + 6;
         this.descLabel.width = 170;
         this.descLabel.text = Globalization.getString("copy.60");
         this._groupDescContainer.addChild(this.descLabel);
         this._latelyPassContainer = new Sprite();
         this._latelyPassContainer.x = this._listContainer.width + 4;
         this._latelyPassContainer.y = this._groupDescContainer.height + 4;
         this.addChildAt(this._latelyPassContainer,0);
         this._latelyPassBg = UIManager.getUISkin("pane_bg");
         this._latelyPassBg.width = 184;
         this._latelyPassBg.height = 163;
         this._latelyPassContainer.addChild(this._latelyPassBg);
         this._latelyPassTitle = new Label(Globalization.getString("copy.61"),TextFormatLib.format_0xEBCE82_12px_center,null,true);
         this._latelyPassTitle.y = 1;
         this._latelyPassTitle.autoSize = "center";
         this._latelyPassTitle.width = this._latelyPassBg.width;
         this._latelyPassContainer.addChild(this._latelyPassTitle);
         this._titlePass = new LatelyPassUI(TextFormatLib.format_0xffb932_12px);
         this._titlePass.bg.visible = false;
         this._titlePass.userName.text = Globalization.wanjianichen;
         this._titlePass.level.text = Globalization.dengji;
         this._titlePass.camp.text = Globalization.zhenying;
         this._titlePass.y = this._latelyPassTitle.y + this._latelyPassTitle.height + 1;
         this._latelyPassContainer.addChild(this._titlePass);
         var _loc2_:int = 0;
         while(_loc2_ < 5)
         {
            if(_loc2_ == 0)
            {
               _loc7_ = new LatelyPassUI(TextFormatLib.format_0xFF00AE_12);
            }
            else if(_loc2_ == 1)
            {
               _loc7_ = new LatelyPassUI(TextFormatLib.format_verdana_0xff0000_12px);
            }
            else if(_loc2_ == 2)
            {
               _loc7_ = new LatelyPassUI(TextFormatLib.format_0xFF6600_12px);
            }
            else
            {
               _loc7_ = new LatelyPassUI();
            }
            _loc7_.y = 40 + _loc2_ * 23;
            this._latelyPassContainer.addChild(_loc7_);
            this.latelyPassArr.push(_loc7_);
            _loc2_++;
         }
         this._lineVer1 = UIManager.getUISkin("split_vertical");
         this._lineVer1.x = 91;
         this._lineVer1.y = 23;
         this._lineVer1.height = 128;
         this._latelyPassContainer.addChild(this._lineVer1);
         this._lineVer2 = UIManager.getUISkin("split_vertical");
         this._lineVer2.x = this._lineVer1.x + 45;
         this._lineVer2.y = 23;
         this._lineVer2.height = 128;
         this._latelyPassContainer.addChild(this._lineVer2);
         this._awardContainer = new Sprite();
         this._awardContainer.y = this._listContainer.height + 4;
         this.addChildAt(this._awardContainer,0);
         this._awardBg = UIManager.getUISkin("pane_bg_light");
         this._awardBg.width = 680;
         this._awardBg.height = 84;
         this._awardContainer.addChild(this._awardBg);
         this._awardIcon = UIManager.getUISkin("passBox");
         this._awardIcon.x = 16;
         this._awardIcon.y = 8;
         this._awardContainer.addChild(this._awardIcon);
         this.bellyLabel = new AwardLabelUI(Globalization.beili);
         this.bellyLabel.x = this._awardIcon.x + this._awardIcon.width + 15;
         this.bellyLabel.y = 12;
         this.bellyLabel.labelValue.text = "96666";
         this._awardContainer.addChild(this.bellyLabel);
         var _loc3_:TextFormat = new TextFormat();
         _loc3_.color = 8322560;
         var _loc4_:TextFormat = new TextFormat();
         _loc4_.color = 16759090;
         this.stoneLabel = new AwardLabelUI(Globalization.getString("Globalization.starStone"),108,32,"label_bg_3char",_loc3_,TextFormatLib.format_0xFFB932_12px);
         this.stoneLabel.x = this.bellyLabel.x + this.bellyLabel.width + 15;
         this.stoneLabel.y = 12;
         this.stoneLabel.labelValue.text = "966662";
         this._awardContainer.addChild(this.stoneLabel);
         this.renownLabel = new AwardLabelUI(Globalization.shengwang);
         this.renownLabel.x = this._awardIcon.x + this._awardIcon.width + 15;
         this.renownLabel.y = this.bellyLabel.y + this.bellyLabel.height + 12;
         this._awardContainer.addChild(this.renownLabel);
         this.expLabel = new AwardLabelUI(Globalization.yueli);
         this.expLabel.x = this.bellyLabel.x + this.bellyLabel.width + 15;
         this.expLabel.y = this.bellyLabel.y + this.bellyLabel.height + 12;
         this._awardContainer.addChild(this.expLabel);
         var _loc5_:int = 0;
         while(_loc5_ < 5)
         {
            _loc8_ = new GetItemDescUI();
            _loc8_.x = 346 + _loc5_ * 67;
            _loc8_.y = 10;
            this._awardContainer.addChild(_loc8_);
            this.itemArr.push(_loc8_);
            _loc8_.visible = false;
            _loc5_++;
         }
         this.enterBtn = new ImgButton(UIManager.getMultiUISkin("enterChallenge"));
         this.enterBtn.x = 192;
         this.enterBtn.y = 392;
         this.addChildAt(this.enterBtn,0);
         this.enterBtn.addEventListener(MouseEvent.CLICK,this.btnClickHandler);
         this.goldPassBtn = new ImgButton(UIManager.getMultiUISkin("goldPass"));
         this.goldPassBtn.x = this.enterBtn.x + this.enterBtn.width + 54;
         this.goldPassBtn.y = this.enterBtn.y;
         this.addChildAt(this.goldPassBtn,0);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this._goldIcon = UIManager.getUISkin("gold");
         this._goldIcon.x = this.goldPassBtn.x + this.goldPassBtn.width + 5;
         this._goldIcon.y = this.goldPassBtn.y + 10;
         addChildAt(this._goldIcon,0);
         this._goldPassLabel = new Label();
         addChildAt(this._goldPassLabel,0);
         this._goldPassLabel.x = this._goldIcon.x + 15;
         this._goldPassLabel.y = this._goldIcon.y - 2;
         this._goldPassLabel.defaultTextFormat = TextFormatLib.format_0xFFB932_12px;
         this._goldPassDecLabel = new Label();
         addChildAt(this._goldPassDecLabel,0);
         this._goldPassDecLabel.x = this._goldIcon.x;
         this._goldPassDecLabel.y = this._goldIcon.y + 15;
         this._goldPassDecLabel.defaultTextFormat = TextFormatLib.format_0x00a8ff_12px_center;
         this._goldPassDecLabel.htmlText = Globalization.getString("copy.81");
      }
      
      public function get canGoldPass() : Boolean
      {
         return this._canGoldPass;
      }
      
      public function set canGoldPass(param1:Boolean) : void
      {
         this._canGoldPass = param1;
         if(this._canGoldPass)
         {
            this.enterBtn.x = 192;
            this.goldPassBtn.visible = true;
            this._goldPassLabel.visible = true;
            this._goldIcon.visible = true;
            this._goldPassDecLabel.visible = true;
            this.goldPassBtn.addEventListener(MouseEvent.CLICK,this.btnClickHandler);
         }
         else
         {
            this.enterBtn.x = 298;
            this.goldPassBtn.visible = false;
            this._goldPassLabel.visible = false;
            this._goldIcon.visible = false;
            this._goldPassDecLabel.visible = false;
            this.goldPassBtn.removeEventListener(MouseEvent.CLICK,this.btnClickHandler);
         }
      }
      
      public function setGoldPassLabelText(param1:String) : void
      {
         this._goldPassLabel.text = param1;
      }
      
      private function btnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         switch(param1.currentTarget)
         {
            case this.enterBtn:
               if(!this.findPreGroupName(this._groupList)[1])
               {
                  _loc2_ = StringUtil.substitute(Globalization.getString("copy.62"),this.findPreGroupName(this._groupList)[0]);
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc2_,
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  return;
               }
               dispatchEvent(new EliteCopyEvent(EliteCopyEvent.ENTER_ELITE_COPY));
               break;
            case this.goldPassBtn:
               dispatchEvent(new EliteCopyEvent(EliteCopyEvent.GOLD_PASS));
         }
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateListData(this._groupList);
         this.changeSelList();
      }
      
      public function setGroupList(param1:Array, param2:Array, param3:Array) : void
      {
         var _loc6_:int = 0;
         if(param1 == null || param1.length == 0)
         {
            return;
         }
         var _loc4_:int = int(param1.length);
         var _loc5_:int = int(param2.length);
         this._groupList = param1;
         this._canChallengeList = param2;
         this._canGoldPassList = param3;
         if(_loc5_ == 0)
         {
            _loc6_ = 0;
            this._curPage = 1;
         }
         else if(_loc5_ <= _loc4_)
         {
            _loc6_ = (_loc5_ - 1) % GROUP_LIST_MAX;
            this._curPage = Math.ceil(_loc5_ / GROUP_LIST_MAX);
         }
         else
         {
            _loc6_ = (_loc4_ - 1) % GROUP_LIST_MAX;
            this._curPage = Math.ceil(_loc4_ / GROUP_LIST_MAX);
         }
         this._pageBtn.init(this._curPage,Math.ceil(_loc4_ / GROUP_LIST_MAX));
         this.updateListData(param1);
         this.setSelListUI(this.groupListArr[_loc6_]);
      }
      
      public function updateChallengeNum(param1:int, param2:int) : void
      {
         this.surplusNum.text = StringUtil.substitute("{0}/{1}",param1,param2);
         this.dayAdd.text = StringUtil.substitute(Globalization.getString("copy.93"),CopyConfig.ELITE_ATTACK_NUM_MAX);
      }
      
      private function updateListData(param1:Array) : void
      {
         var _loc6_:GroupUI = null;
         var _loc7_:Object = null;
         this.removeGroupListUI();
         this._curPage = this._pageBtn.currentPage;
         var _loc2_:int = int(this._pageBtn.totalPage);
         var _loc3_:int = int(param1.length);
         var _loc4_:int = (this._curPage - 1) * GROUP_LIST_MAX;
         var _loc5_:int = this._curPage < _loc2_ ? int(this._curPage * GROUP_LIST_MAX) : _loc3_;
         while(_loc4_ < _loc5_)
         {
            if(param1[_loc4_] != null)
            {
               _loc6_ = this.groupListArr[_loc4_ % GROUP_LIST_MAX];
               _loc7_ = param1[_loc4_];
               _loc6_.setGroupData(_loc7_.groupId,_loc7_.iconUrl,_loc7_.name,_loc7_.level,_loc7_.desc,_loc7_.condition);
               this.groupListCon.addChild(_loc6_);
               _loc6_.addEventListener(MouseEvent.CLICK,this.onGroupClick);
               _loc6_.addEventListener(MouseEvent.MOUSE_OVER,this.onGroupOver);
               _loc6_.addEventListener(MouseEvent.MOUSE_OUT,this.onGroupOver);
               if(this._canChallengeList != null)
               {
                  _loc6_.canEnter = this._canChallengeList.indexOf(_loc6_.eliteCopyID) != -1 ? true : false;
               }
               else
               {
                  _loc6_.canEnter = false;
               }
               this._curListIds.push(_loc7_.groupId);
            }
            _loc4_++;
         }
      }
      
      private function onGroupOver(param1:MouseEvent) : void
      {
         var _loc2_:GroupUI = null;
         var _loc3_:Point = null;
         _loc2_ = param1.target as GroupUI;
         switch(param1.type)
         {
            case MouseEvent.MOUSE_OVER:
               _loc2_.listOverHandler(true);
               _loc3_ = this.getCurGroupPoint(_loc2_);
               this._groupSuspensionUI.x = _loc3_.x;
               this._groupSuspensionUI.y = _loc3_.y;
               this._groupSuspensionUI.visible = true;
               this._groupSuspensionUI.updateData(_loc2_.groupName.text,_loc2_.groupDesc,_loc2_.canEnter,_loc2_.challengeCondition);
               break;
            case MouseEvent.MOUSE_OUT:
               _loc2_.listOverHandler(false);
               this._groupSuspensionUI.visible = false;
         }
      }
      
      private function onGroupClick(param1:MouseEvent) : void
      {
         var _loc2_:EliteCopyEvent = new EliteCopyEvent(EliteCopyEvent.COPY_CLICK);
         _loc2_.copyID = GroupUI(param1.currentTarget).eliteCopyID;
         this.setSelListUI(GroupUI(param1.currentTarget));
         dispatchEvent(_loc2_);
      }
      
      private function removeGroupListUI() : void
      {
         var _loc1_:GroupUI = null;
         this._curListIds = [];
         while(this.groupListCon.numChildren)
         {
            _loc1_ = this.groupListCon.getChildAt(0) as GroupUI;
            _loc1_.removeEventListener(MouseEvent.CLICK,this.onGroupClick);
            _loc1_.removeEventListener(MouseEvent.MOUSE_OVER,this.onGroupOver);
            _loc1_.removeEventListener(MouseEvent.MOUSE_OUT,this.onGroupOver);
            this.groupListCon.removeChild(_loc1_);
         }
      }
      
      public function updateLatelyPassInfo(param1:Array) : void
      {
         var passUI:LatelyPassUI = null;
         var info:Object = null;
         var userPassInfo:Array = param1;
         var len:int = int(this.latelyPassArr.length);
         var i:int = 0;
         while(i < len)
         {
            passUI = this.latelyPassArr[i];
            passUI.addEventListener(MouseEvent.CLICK,this.onClickPassUI);
            info = userPassInfo[i];
            if(info)
            {
               passUI.isEmpty = false;
               passUI.uid = info.uid;
               passUI.userName.text = info.uname;
               passUI.level.text = info.lv.toString();
               passUI.camp.text = XmlManager.campXml.elements().(@id == info.group_id).@name;
            }
            else
            {
               passUI.isEmpty = true;
               passUI.userName.text = "";
               passUI.level.text = "";
               passUI.camp.text = "";
            }
            i++;
         }
      }
      
      private function onClickPassUI(param1:MouseEvent) : void
      {
         var _loc2_:LatelyPassUI = LatelyPassUI(param1.currentTarget);
         if(_loc2_.isEmpty)
         {
            return;
         }
         var _loc3_:int = _loc2_.uid;
         var _loc4_:String = _loc2_.userName.text;
         UserBaseInfoGroup.instance.addUserBaseInfo(_loc3_,_loc4_);
         MenuInfo.show(param1.stageX,param1.stageY,_loc3_);
      }
      
      public function updateGroupInfo(param1:Array, param2:Array) : void
      {
         var _loc5_:SlotTemplete = null;
         this.descLabel.text = this._selGroupUI.groupDesc ? this._selGroupUI.groupDesc : "";
         if(param1 != null && param1.length != 0)
         {
            this.bellyLabel.labelValue.text = param1[0];
            this.stoneLabel.labelValue.text = param1[1];
            this.renownLabel.labelValue.text = param1[2];
            this.expLabel.labelValue.text = param1[3];
         }
         var _loc3_:int = int(this.itemArr.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param2[_loc4_] != null)
            {
               this.itemArr[_loc4_].visible = true;
               _loc5_ = new SlotTemplete();
               _loc5_.tempID = param2[_loc4_].itemTemId;
               this.itemArr[_loc4_].itemSlot.setItem(_loc5_,false,false,false,false);
               if(param2[_loc4_].descText != null)
               {
                  this.itemArr[_loc4_].itemDropDesc.text = param2[_loc4_].descText;
                  this.itemArr[_loc4_].updateDescLocation();
               }
               else
               {
                  this.itemArr[_loc4_].itemDropDesc.text = "";
               }
            }
            else
            {
               this.itemArr[_loc4_].visible = false;
            }
            _loc4_++;
         }
      }
      
      private function getCurGroupPoint(param1:GroupUI) : Point
      {
         var _loc2_:Rectangle = param1.getBounds(param1.parent);
         return new Point(_loc2_.x + _loc2_.width + 2,_loc2_.y + _loc2_.height + 2);
      }
      
      private function setSelListUI(param1:GroupUI) : void
      {
         if(this._selGroupUI != null)
         {
            this._selGroupUI.setSelectStatus(false);
         }
         this._selGroupUI = param1;
         this._selGroupUI.setSelectStatus(true);
         this._selGroupUIId = this._selGroupUI.eliteCopyID;
         if(this._canGoldPassList != null)
         {
            this.canGoldPass = this._canGoldPassList.indexOf(this._selGroupUIId) != -1 ? true : false;
         }
         else
         {
            this.canGoldPass = false;
         }
      }
      
      private function findPreGroupName(param1:Array) : Array
      {
         var _loc3_:Boolean = false;
         var _loc2_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            if(param1[_loc4_].groupId == this._selGroupUIId)
            {
               _loc3_ = this._canChallengeList.indexOf(this._selGroupUIId) != -1 ? true : false;
               if(_loc4_ == 0)
               {
                  return ["",_loc3_];
               }
               return [param1[_loc4_ - 1].name,_loc3_];
            }
            _loc4_++;
         }
         return [];
      }
      
      private function changeSelList() : void
      {
         var _loc1_:int = int(this.groupListArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.groupListArr[_loc2_].setSelectStatus(false);
            _loc2_++;
         }
         if(this._curListIds.indexOf(this._selGroupUIId) == -1)
         {
            return;
         }
         var _loc3_:int = this._curListIds.indexOf(this._selGroupUIId);
         this.groupListArr[_loc3_].setSelectStatus(true);
      }
   }
}

