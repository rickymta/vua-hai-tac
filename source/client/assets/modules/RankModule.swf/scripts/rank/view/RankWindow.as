package rank.view
{
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritManager;
   import game.data.user.RolesManager;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.items.framework.templates.Template_Dress;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.HeroStandAnimation;
   import game.modules.user.view.SpiritSkillSlot;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.copy.Copy;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.user.TitleData;
   import game.xmlParsers.user.TitleManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.infoMC.TitleInfoMc;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.resources.ResourceManager;
   import rank.mediators.RankMediator;
   import rank.view.component.EquipedList;
   import rank.view.component.MemberItem;
   import util.ChineseString;
   
   public class RankWindow extends PopUpWindow
   {
      
      public static const NAME:String = "RankWindow";
      
      private var tabpan:TabPane;
      
      private var myRankTF:Label;
      
      private var page:PageNavigator;
      
      private var nameTF:Label;
      
      private var heroAnimation:HeroStandAnimation;
      
      private var jobTF:Label;
      
      private var dynamicTF:Label;
      
      private var guildTF:Label;
      
      private var selectMember:MemberItem;
      
      private var equipList:EquipedList;
      
      private var achievementTF:Label;
      
      private var _fightForceImg:UISkin;
      
      private var _fightForceLabel:Label;
      
      private var _titleId:int;
      
      public var demonIcon:SpiritSkillSlot;
      
      private var memberList:Array;
      
      private var selectIndex:int;
      
      private var textEvent:TextEvent;
      
      private var selectFlag:Boolean = true;
      
      public function RankWindow()
      {
         var _loc28_:UISkin = null;
         var _loc29_:MemberItem = null;
         super(690,430);
         this.isLive = false;
         this.allowDrag = true;
         this.setTitleImageData(UIManager.getUISkin("title_rank").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.x = -3;
         _loc1_.y = 3;
         _loc1_.width = 360;
         pane.addChild(_loc1_);
         this.tabpan = new TabPane([ResourceManager.getInstance().getString("Globalization","RankWindow.2"),ResourceManager.getInstance().getString("Globalization","RankWindow.3"),ResourceManager.getInstance().getString("Globalization","RankWindow.4"),ResourceManager.getInstance().getString("Globalization","RankWindow.5"),ResourceManager.getInstance().getString("Globalization","RankWindow.6")],0,75);
         this.tabpan.x = 3;
         this.tabpan.y = 20;
         pane.addChild(this.tabpan);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.x = 6;
         _loc2_.y = 25;
         _loc2_.width = 375;
         _loc2_.height = 352;
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(ResourceManager.getInstance().getString("Globalization","RankWindow.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 13;
         _loc3_.y = 40;
         pane.addChild(_loc3_);
         var _loc4_:Label = new Label(ResourceManager.getInstance().getString("Globalization","RankWindow.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 75;
         _loc4_.y = 40;
         pane.addChild(_loc4_);
         var _loc5_:Label = new Label(ResourceManager.getInstance().getString("Globalization","RankWindow.10"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 255;
         _loc5_.y = 40;
         pane.addChild(_loc5_);
         var _loc6_:Label = new Label(ResourceManager.getInstance().getString("Globalization","RankWindow.11"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc6_.x = 343;
         _loc6_.y = 40;
         pane.addChild(_loc6_);
         this.dynamicTF = new Label(ResourceManager.getInstance().getString("Globalization","RankWindow.12"),TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727],false);
         this.dynamicTF.x = 158;
         this.dynamicTF.y = 40;
         this.dynamicTF.width = 60;
         this.dynamicTF.height = 60;
         pane.addChild(this.dynamicTF);
         var _loc7_:UISkin = UIManager.getUISkin("text_bg");
         _loc7_.x = 15;
         _loc7_.y = 330;
         _loc7_.width = 353;
         _loc7_.height = 30;
         pane.addChild(_loc7_);
         var _loc8_:Label = new Label(ResourceManager.getInstance().getString("Globalization","RankWindow.14"),TextFormatLib.format_0xFFB932_14px,[FilterLib.glow_0x272727]);
         _loc8_.x = 110;
         _loc8_.y = 335;
         pane.addChild(_loc8_);
         this.myRankTF = new Label("",TextFormatLib.format_verdana_0xffed89_14px,[FilterLib.glow_0x272727]);
         this.myRankTF.x = 205;
         this.myRankTF.y = 335;
         pane.addChild(this.myRankTF);
         var _loc9_:int = 10;
         var _loc10_:int = 60;
         var _loc11_:int = 0;
         while(_loc11_ < 10)
         {
            _loc28_ = UIManager.getUISkin("text_bg");
            _loc28_.x = _loc9_;
            _loc28_.y = _loc10_;
            _loc28_.width = 360;
            _loc28_.height = 21;
            pane.addChild(_loc28_);
            _loc10_ += 24;
            _loc11_ += 1;
         }
         var _loc12_:UISkin = UIManager.getUISkin("split_vertical");
         _loc12_.x = 44;
         _loc12_.y = 28;
         _loc12_.height = 265;
         pane.addChild(_loc12_);
         var _loc13_:UISkin = UIManager.getUISkin("split_vertical");
         _loc13_.x = 146;
         _loc13_.y = 28;
         _loc13_.height = 265;
         pane.addChild(_loc13_);
         var _loc14_:UISkin = UIManager.getUISkin("split_vertical");
         _loc14_.x = 226;
         _loc14_.y = 28;
         _loc14_.height = 265;
         pane.addChild(_loc14_);
         var _loc15_:UISkin = UIManager.getUISkin("split_vertical");
         _loc15_.x = 337;
         _loc15_.y = 28;
         _loc15_.height = 265;
         pane.addChild(_loc15_);
         this.page = new PageNavigator();
         this.page.x = 130;
         this.page.y = 305;
         this.page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         this.page.totalPage = 10;
         pane.addChild(this.page);
         var _loc16_:UISkin = UIManager.getUISkin("group_bg");
         _loc16_.x = 385;
         _loc16_.y = 25;
         _loc16_.width = 288;
         _loc16_.height = 352;
         pane.addChild(_loc16_);
         var _loc17_:UISkin = UIManager.getUISkin("icon_bg");
         _loc17_.width = 272;
         _loc17_.height = 262;
         _loc17_.x = 393;
         _loc17_.y = 30;
         pane.addChild(_loc17_);
         var _loc18_:UISkin = UIManager.getUISkin("text_bg");
         _loc18_.x = 430;
         _loc18_.y = 295;
         pane.addChild(_loc18_);
         var _loc19_:Label = new Label(ResourceManager.getInstance().getString("Globalization","RankWindow.24"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc19_.x = 450;
         _loc19_.y = 296;
         pane.addChild(_loc19_);
         this.jobTF = new Label("",TextFormatLib.white_12px_center,[FilterLib.glow_0x272727],false);
         this.jobTF.x = 500;
         this.jobTF.y = 296;
         this.jobTF.height = 20;
         this.jobTF.width = 135;
         pane.addChild(this.jobTF);
         var _loc20_:UISkin = UIManager.getUISkin("herofriends_standSkin");
         _loc20_.x = 395;
         _loc20_.y = 0;
         pane.addChild(_loc20_);
         var _loc21_:UISkin = UIManager.getUISkin("text_bg");
         _loc21_.x = 430;
         _loc21_.y = 320;
         pane.addChild(_loc21_);
         var _loc22_:Label = new Label(ResourceManager.getInstance().getString("Globalization","RankWindow.28"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc22_.x = 450;
         _loc22_.y = 321;
         pane.addChild(_loc22_);
         this.achievementTF = new Label("",TextFormatLib.white_12px_center,[FilterLib.glow_0x272727],false);
         this.achievementTF.x = 500;
         this.achievementTF.y = 321;
         this.achievementTF.height = 20;
         this.achievementTF.width = 135;
         pane.addChild(this.achievementTF);
         this.achievementTF.addEventListener(MouseEvent.ROLL_OVER,this.onTitleRollOver);
         this.achievementTF.addEventListener(MouseEvent.ROLL_OUT,this.onTitleRollOver);
         var _loc23_:UISkin = UIManager.getUISkin("text_bg");
         _loc23_.x = 430;
         _loc23_.y = 345;
         pane.addChild(_loc23_);
         var _loc24_:Label = new Label(ResourceManager.getInstance().getString("Globalization","RankWindow.31"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         _loc24_.x = 450;
         _loc24_.y = 346;
         pane.addChild(_loc24_);
         this.guildTF = new Label("",TextFormatLib.format_0xFFF600_12px_center,[FilterLib.glow_0x272727],false);
         this.guildTF.x = 500;
         this.guildTF.y = 346;
         this.guildTF.height = 20;
         this.guildTF.width = 135;
         this.guildTF.addEventListener(TextEvent.LINK,this.onLinkHandler);
         pane.addChild(this.guildTF);
         this.heroAnimation = new HeroStandAnimation();
         this.heroAnimation.x = 470;
         this.heroAnimation.y = 75;
         pane.addChild(this.heroAnimation);
         this.nameTF = new Label("",TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727],false);
         this.nameTF.x = 440;
         this.nameTF.y = 38;
         this.nameTF.height = 20;
         this.nameTF.width = 160;
         this.nameTF.autoSize = "center";
         this.nameTF.addEventListener(TextEvent.LINK,this.onLinkHandler);
         pane.addChild(this.nameTF);
         this.equipList = new EquipedList();
         this.equipList.x = 400;
         this.equipList.y = 60;
         pane.addChild(this.equipList);
         this._fightForceImg = UIManager.getUISkin("seeObj_fightValue");
         this._fightForceImg.x = 470;
         this._fightForceImg.y = 60;
         pane.addChild(this._fightForceImg);
         this._fightForceLabel = new Label("",TextFormatLib.format_0xffb932_12px_center);
         this._fightForceLabel.x = 516;
         this._fightForceLabel.y = 60;
         pane.addChild(this._fightForceLabel);
         this.memberList = [];
         var _loc25_:int = 10;
         var _loc26_:int = 59;
         var _loc27_:int = 0;
         while(_loc27_ < 10)
         {
            _loc29_ = new MemberItem();
            _loc29_.x = _loc25_;
            _loc29_.y = _loc26_;
            pane.addChild(_loc29_);
            _loc26_ += 24;
            this.memberList.push(_loc29_);
            _loc27_ += 1;
         }
         this.demonIcon = new SpiritSkillSlot();
         this.demonIcon.x = 470;
         this.demonIcon.y = 30 + 90;
         addChild(this.demonIcon);
         this.demonIcon.visible = false;
         this.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         AppFacade.instance.registerMediator(new RankMediator(this));
         this.showHander = this.showHandler;
      }
      
      private function onTitleRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Label = null;
         var _loc3_:Point = null;
         _loc2_ = param1.target as Label;
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               if(this._titleId == 0)
               {
                  return;
               }
               TitleInfoMc.setContent(this._titleId);
               _loc3_ = _loc2_.localToGlobal(new Point(_loc2_.width,0));
               TitleInfoMc.show(_loc3_);
               break;
            case MouseEvent.ROLL_OUT:
               TitleInfoMc.hide();
         }
      }
      
      private function showHandler(param1:Object) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GET_RANK,this.getContextByPage(this.tabpan.selectedIndex));
         AppFacade.instance.sendNotification(NoticeConst.CS_GET_RANK_MYRANK,this.tabpan.selectedIndex);
      }
      
      private function onLinkHandler(param1:TextEvent) : void
      {
         this.textEvent = param1;
         param1.stopPropagation();
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         if(param1.target.parent == this.tabpan)
         {
            if(this.selectIndex == this.tabpan.selectedIndex)
            {
               return;
            }
            this.page.currentPage = 1;
            switch(this.tabpan.selectedIndex)
            {
               case 0:
                  this.dynamicTF.text = ResourceManager.getInstance().getString("Globalization","RankWindow.35");
                  break;
               case 1:
                  this.dynamicTF.text = ResourceManager.getInstance().getString("Globalization","RankWindow.36");
                  break;
               case 2:
                  this.dynamicTF.text = ResourceManager.getInstance().getString("Globalization","RankWindow.37");
                  break;
               case 3:
                  this.dynamicTF.text = ResourceManager.getInstance().getString("Globalization","RankWindow.38");
                  break;
               case 4:
                  this.dynamicTF.text = ResourceManager.getInstance().getString("Globalization","RankWindow.39");
                  break;
               default:
                  this.dynamicTF.text = ResourceManager.getInstance().getString("Globalization","RankWindow.40");
            }
            this.selectIndex = this.tabpan.selectedIndex;
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_RANK,this.getContextByPage(this.tabpan.selectedIndex));
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_RANK_MYRANK,this.tabpan.selectedIndex);
         }
         else if(this.memberList.indexOf(param1.target) >= 0)
         {
            if(this.selectFlag)
            {
               if(this.selectMember != null)
               {
                  this.selectMember.selected = false;
               }
               this.selectFlag = false;
               this.selectMember = MemberItem(param1.target);
               this.selectMember.selected = true;
               this.nameTF.htmlText = "<u><a href=\'event:player." + this.selectMember.userID + "\'>Lv." + this.selectMember.level + "  " + this.selectMember.uname + "</a></u>";
               this.guildTF.htmlText = "<u><a href=\'event:guild." + this.selectMember.guild_id + "\'>" + this.selectMember.guild_name + "</a></u>";
               AppFacade.instance.sendNotification(NoticeConst.CS_GET_RANK_USERINFO,int(this.selectMember.userID));
            }
         }
         else if(this.nameTF == param1.target)
         {
            if(this.textEvent != null)
            {
               if(this.textEvent.text.indexOf("player") >= 0)
               {
                  if(int(this.textEvent.text.substring(7)) == MainData.getInstance().userData.uid)
                  {
                     return;
                  }
                  UserBaseInfoGroup.instance.addUserBaseInfo(int(this.textEvent.text.substring(7)),this.selectMember.uname);
                  _loc2_ = this.localToGlobal(new Point(this.mouseX,this.mouseY));
                  MenuInfo.show(_loc2_.x,_loc2_.y,int(this.textEvent.text.substring(7)),[MenuInfo.SHOWINFO,MenuInfo.ADDFRIEND,MenuInfo.CHAT_PRIVATE,MenuInfo.SHIELD]);
               }
               this.textEvent = null;
            }
         }
         else if(this.guildTF == param1.target)
         {
            if(this.textEvent != null)
            {
               if(this.textEvent.text.indexOf("guild") >= 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_GETGUILDINFOBYID,int(this.textEvent.text.substring(6)));
               }
            }
            this.textEvent = null;
         }
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GET_RANK,this.getContextByPage(this.tabpan.selectedIndex));
      }
      
      private function getContextByPage(param1:int) : Array
      {
         return [param1,(this.page.currentPage - 1) * 10,10];
      }
      
      public function setRankData(param1:Array) : void
      {
         var _loc2_:Array = null;
         var _loc4_:MemberItem = null;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:String = null;
         var _loc8_:Copy = null;
         _loc2_ = param1[0];
         if(this.selectMember != null)
         {
            this.selectMember.selected = false;
         }
         var _loc3_:int = int(this.memberList.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = MemberItem(this.memberList[_loc5_]);
            if(_loc2_[_loc5_] != null)
            {
               _loc4_.visible = true;
               switch(param1[1])
               {
                  case 0:
                  case 1:
                     _loc6_ = _loc2_[_loc5_].level;
                     break;
                  case 2:
                     _loc6_ = _loc2_[_loc5_].prestige_num;
                     break;
                  case 3:
                     _loc6_ = ChineseString.desNumbyScale(int(_loc2_[_loc5_].achieve_point) * 10000,1,0,false,1);
                     break;
                  case 4:
                     _loc8_ = CopyManager.getCopy(int(_loc2_[_loc5_].copy_id));
                     _loc6_ = _loc8_.name;
               }
               _loc7_ = UrlManager.getSexUrl(RolesManager.instance.getSexIsMan(int(_loc2_[_loc5_].utid)));
               _loc4_.setValues(_loc2_[_loc5_].uid,_loc2_[_loc5_].guild_id,_loc2_[_loc5_].guild_name,_loc6_,_loc2_[_loc5_].uname,_loc2_[_loc5_].level,(this.page.currentPage - 1) * 10 + _loc5_ + 1,UrlManager.getGroupByID(_loc2_[_loc5_].group_id),_loc7_);
               if(_loc5_ == 0)
               {
                  _loc4_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               }
            }
            else
            {
               _loc4_.visible = false;
            }
            _loc5_ += 1;
         }
      }
      
      public function setRankUserInfo(param1:Object) : void
      {
         var _loc3_:Template_Dress = null;
         var _loc4_:Array = null;
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:String = null;
         var _loc9_:Object = null;
         var _loc10_:XML = null;
         var _loc11_:SpiritData = null;
         this.selectFlag = true;
         this.equipList.setHeroData(param1.armingInfo,param1.dress);
         if(this.heroAnimation)
         {
            this.heroAnimation.dispose();
            pane.removeChild(this.heroAnimation);
            this.heroAnimation = null;
         }
         this.demonIcon.setData(null);
         this._fightForceLabel.text = String(param1.fight_force);
         this.heroAnimation = new HeroStandAnimation();
         this.heroAnimation.x = 470;
         this.heroAnimation.y = 75;
         pane.addChildAt(this.heroAnimation,this.equipList.parent.getChildIndex(this.equipList));
         if(Boolean(param1.dress) && !(param1.dress[1] is Array))
         {
            _loc3_ = ItemManager.getInstance().getItemTemplate(param1.dress[1].item_template_id) as Template_Dress;
            if(_loc3_.isChangeModel == 1)
            {
               _loc4_ = _loc3_.canDressHero.split(",");
               _loc5_ = _loc4_.length;
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  _loc7_ = _loc4_[_loc6_].split("|");
                  if(int(_loc7_[0]) == int(param1.master_htid))
                  {
                     _loc8_ = _loc7_[1];
                     this.heroAnimation.refreshWithSWFName(_loc8_);
                     break;
                  }
                  _loc6_++;
               }
            }
            else
            {
               this.heroAnimation.refresh(int(param1.master_htid));
            }
         }
         else
         {
            this.heroAnimation.refresh(int(param1.master_htid));
         }
         if(param1.master_haki_id > 0)
         {
            this.heroAnimation.refreshRoleManlyMC(int(param1.master_haki_id));
         }
         this.jobTF.text = HeroDataUtil.indexNextTranforGetTitle(param1.transferNum,param1.master_htid);
         var _loc2_:TitleData = TitleManager.getInstance().getTitleNameByID(param1.title);
         this._titleId = param1.title;
         if(_loc2_ != null)
         {
            this.achievementTF.text = _loc2_.titleName;
            this.achievementTF.buttonMode = true;
         }
         else
         {
            this.achievementTF.text = "";
            this.achievementTF.buttonMode = false;
         }
         if(Object(param1.elvesinfo).hasOwnProperty("elveTid"))
         {
            _loc9_ = param1.elvesinfo;
            _loc10_ = SpiritManager.instance.getSpiritXml(String(_loc9_.elveTid));
            _loc11_ = new SpiritData(String(1),_loc10_,_loc9_);
            this.demonIcon.setData(_loc11_);
            this.demonIcon.visible = true;
         }
         else
         {
            this.demonIcon.visible = false;
         }
      }
      
      public function setMyRank(param1:Object) : void
      {
         this.myRankTF.text = int(param1) == 0 ? ResourceManager.getInstance().getString("Globalization","RankWindow.47") : param1.toString();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(RankMediator.NAME);
      }
   }
}

