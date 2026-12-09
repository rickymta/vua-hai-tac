package view
{
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import game.data.*;
   import game.data.tech.AffixType;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.model.player.PlayerType;
   import game.modules.rideDecoration.mediator.DecorationMediator;
   import game.modules.rideDecoration.view.RideDecorationPane;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mediator.RidPetWindowMediator;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class RidPetWindow extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      public var petName:Label;
      
      public var rideBtn:Button;
      
      public var demountBtn:Button;
      
      public var info:PlayerInfo;
      
      public var role:Object;
      
      public var arrRide:Array;
      
      public var rideID:int = 0;
      
      private var h:Number = 0;
      
      private var w:Number = 0;
      
      private var sp:UISprite;
      
      private var allSp:UISprite;
      
      public var bgTxt:UISkin;
      
      public var commonBtn:Button;
      
      public var propBtn:Button;
      
      public var goldBtn:Button;
      
      public var primeBtn:Button;
      
      public var freeTimes:int;
      
      public var expTxt:Label;
      
      public var bar:ProgressBar;
      
      public var txt_exp:Label;
      
      public var level:int;
      
      public var pageBtn:PageNavigator;
      
      private var currentPage:uint;
      
      private var showRid:int = 0;
      
      public var current_id:int;
      
      public var itemArr:Array;
      
      public var spStar:UISprite;
      
      public var spRide:UISprite;
      
      public var spAllRide:UISprite;
      
      public var isFullLevel:Boolean = false;
      
      public var itemSp:UISprite;
      
      public var decorateMc:RideDecorationPane;
      
      public var genosiderWin:GenosiderPanel;
      
      public function RidPetWindow()
      {
         var petBg:UISkin;
         var _tab_bg:UISkin;
         var listBg:UISkin;
         var bg:UISkin;
         var ClassReference:Class;
         var nature_bg:UISkin = null;
         var titleTxt:Label = null;
         var next_Bg:UISkin = null;
         var next_titleTxt:Label = null;
         this.arrRide = [];
         this.itemArr = [];
         super(699,490);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("rideTitle").bitmapData);
         petBg = UIManager.getUISkin("group_bg");
         petBg.x = 7;
         petBg.y = 56;
         petBg.setSize(676,416);
         addChild(petBg);
         _tab_bg = UIManager.getUISkin("tab_bg");
         addChild(_tab_bg);
         this.tab = new TabPane([Globalization.getString("ridePet.20"),Globalization.getString("ridePet.32"),Globalization.getString("changeRoleWord.6")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 17;
         this.tab.y = 50;
         addChild(this.tab);
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         _tab_bg.setSize(310,this.tab.height);
         _tab_bg.x = 3;
         _tab_bg.y = 25;
         listBg = UIManager.getUISkin("pane_bg");
         listBg.setSize(136,395);
         listBg.y = 19;
         this.tab.addToTab(listBg,0);
         bg = UIManager.getUISkin("rideBottle");
         bg.x = 143;
         bg.y = 19;
         bg.setSize(377,345);
         this.tab.addToTab(bg,0);
         this.itemSp = new UISprite();
         this.tab.addToTab(this.itemSp,0);
         this.petName = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.petName.x = 302;
         this.petName.y = 25;
         addChild(this.petName);
         this.tab.addToTab(this.petName,0);
         ClassReference = getDefinitionByName("train.map.player.HeroRole") as Class;
         this.info = new PlayerInfo();
         this.info.uid = MainData.getInstance().userData.uid;
         this.info.uniqueId = this.info.uid.toString();
         this.info.type = PlayerType.human;
         this.info.name = MainData.getInstance().userData.uname;
         this.info.typeid = XmlManager.roleConf.role.(@htid == MainData.getInstance().groupData.roleModle.htid)[0].@imgID;
         this.info.roleTemplateID = MainData.getInstance().groupData.roleModle.htid;
         this.info.dress = GlobalDataManager.instance.heroInfo.dress;
         this.role = new ClassReference();
         this.role.info = this.info;
         this.role.head.setTxtColor(16772489);
         this.role.initRole(this.info.typeid,this.info.roleTemplateID,this.info.dress,-1,-1);
         this.role.x = 315;
         this.role.y = 317;
         addChild(this.role as DisplayObject);
         this.tab.addToTab(this.role as DisplayObject,0);
         nature_bg = UIManager.getUISkin("pane_bg");
         nature_bg.x = 525;
         nature_bg.y = 16;
         this.tab.addToTab(nature_bg,0);
         nature_bg.setSize(134,180);
         this.sp = new UISprite();
         this.sp.x = 525;
         this.sp.y = 20;
         this.tab.addToTab(this.sp,0);
         titleTxt = new Label(Globalization.getString("ridePet.21"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         titleTxt.autoSize = "center";
         titleTxt.x = 526;
         titleTxt.y = 18;
         titleTxt.width = 131;
         this.tab.addToTab(titleTxt,0);
         next_Bg = UIManager.getUISkin("pane_bg");
         next_Bg.x = 525;
         next_Bg.y = 216;
         next_Bg.setSize(134,180);
         this.tab.addToTab(next_Bg,0);
         this.allSp = new UISprite();
         this.allSp.x = 525;
         this.allSp.y = 224;
         this.tab.addToTab(this.allSp,0);
         next_titleTxt = new Label(Globalization.getString("ridePet.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         next_titleTxt.autoSize = "center";
         next_titleTxt.x = 526;
         next_titleTxt.y = 218;
         next_titleTxt.width = 131;
         this.tab.addToTab(next_titleTxt,0);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 16;
         this.pageBtn.y = 375;
         this.tab.addToTab(this.pageBtn,0);
         this.rideBtn = new Button("",null,120,UIManager.getMultiUISkin("rideMount"));
         this.rideBtn.x = 260;
         this.rideBtn.y = 370;
         this.tab.addToTab(this.rideBtn,0);
         this.rideBtn.addEventListener(MouseEvent.CLICK,this.rideClickHander);
         this.demountBtn = new Button("",null,120,UIManager.getMultiUISkin("rideDisMount"));
         this.demountBtn.x = 260;
         this.demountBtn.y = 370;
         this.tab.addToTab(this.demountBtn,0);
         this.demountBtn.addEventListener(MouseEvent.CLICK,this.demountBtnClick);
         this.decorateMc = new RideDecorationPane();
         this.decorateMc.visible = false;
         this.tab.addToTab(this.decorateMc,1);
         this.genosiderWin = new GenosiderPanel();
         this.genosiderWin.y = 15;
         this.tab.addToTab(this.genosiderWin,2);
         AppFacade.instance.registerMediator(new RidPetWindowMediator(this));
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex == 1)
         {
            this.decorateMc.visible = true;
         }
         else
         {
            this.decorateMc.visible = false;
         }
         if(this.tab.selectedIndex == 2)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GETCOLLECTRIDE_GETINFO);
         }
      }
      
      public function inSprite() : void
      {
         var _loc10_:UISkin = null;
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc1_.x = 5;
         _loc1_.y = 20;
         _loc1_.setSize(508,354);
         this.tab.addToTab(_loc1_,2);
         var _loc2_:UISkin = UIManager.getUISkin("rideBigBottle");
         _loc2_.x = 5;
         _loc2_.y = 20;
         _loc2_.setSize(508,354);
         this.tab.addToTab(_loc2_,2);
         var _loc3_:UISkin = UIManager.getUISkin("ride_starBg");
         _loc3_.x = 10;
         _loc3_.y = 310;
         this.tab.addToTab(_loc3_,2);
         var _loc4_:int = 0;
         while(_loc4_ < 10)
         {
            _loc10_ = UIManager.getUISkin("grayStar");
            _loc10_.x = 22 + _loc4_ * 45;
            _loc10_.y = 310;
            this.tab.addToTab(_loc10_,2);
            _loc4_++;
         }
         this.bar = new ProgressBar(UIManager.getUISkin("blueExp"),UIManager.getUISkin("expBotton"),510,1,502);
         this.bar.x = 7;
         this.bar.y = 350;
         this.bar.skinPositionTo(3,4);
         this.tab.addToTab(this.bar,2);
         var _loc5_:Label = new Label(Globalization.getString("ridePet.23"),TextFormatLib.format_0xFFFFFF_12px_center,[FilterLib.glow_0x272727]);
         _loc5_.x = 170;
         _loc5_.y = 350;
         this.tab.addToTab(_loc5_,2);
         this.spStar = new UISprite();
         this.tab.addToTab(this.spStar,2);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,[FilterLib.glow_0x272727]);
         this.txt_exp.x = 240;
         this.txt_exp.y = 350;
         this.tab.addToTab(this.txt_exp,2);
         this.commonBtn = new Button(Globalization.getString("ridePet.24"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("button_big"));
         this.commonBtn.x = 20;
         this.commonBtn.y = 380;
         this.commonBtn.name = "commonBtn";
         this.tab.addToTab(this.commonBtn,2);
         this.propBtn = new Button(Globalization.getString("ridePet.25"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("button_big"));
         this.propBtn.x = 140;
         this.propBtn.y = 380;
         this.propBtn.name = "propBtn";
         this.tab.addToTab(this.propBtn,2);
         this.goldBtn = new Button(Globalization.getString("ridePet.26"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("button_big"));
         this.goldBtn.x = 260;
         this.goldBtn.y = 380;
         this.goldBtn.name = "goldBtn";
         this.tab.addToTab(this.goldBtn,2);
         this.primeBtn = new Button(Globalization.getString("ridePet.27"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("button_big"));
         this.primeBtn.x = 380;
         this.primeBtn.y = 380;
         this.primeBtn.name = "primeBtn";
         this.tab.addToTab(this.primeBtn,2);
         var _loc6_:UISkin = UIManager.getUISkin("pane_bg");
         _loc6_.x = 525;
         _loc6_.y = 16;
         this.tab.addToTab(_loc6_,2);
         _loc6_.setSize(134,180);
         this.spRide = new UISprite();
         this.spRide.x = 525;
         this.spRide.y = 20;
         this.tab.addToTab(this.spRide,2);
         var _loc7_:Label = new Label(Globalization.getString("ridePet.21"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc7_.autoSize = "center";
         _loc7_.x = 526;
         _loc7_.y = 18;
         _loc7_.width = 131;
         this.tab.addToTab(_loc7_,2);
         var _loc8_:UISkin = UIManager.getUISkin("pane_bg");
         _loc8_.x = 525;
         _loc8_.y = 216;
         _loc8_.setSize(134,180);
         this.tab.addToTab(_loc8_,2);
         this.spAllRide = new UISprite();
         this.spAllRide.x = 525;
         this.spAllRide.y = 224;
         this.tab.addToTab(this.spAllRide,2);
         var _loc9_:Label = new Label(Globalization.getString("ridePet.28"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.autoSize = "center";
         _loc9_.x = 526;
         _loc9_.y = 218;
         _loc9_.width = 131;
         this.tab.addToTab(_loc9_,2);
      }
      
      private function demountBtnClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_DEMOUNT_PET);
      }
      
      public function rideClickHander(param1:MouseEvent) : void
      {
         if(this.arrRide.length == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ridePet.8"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_RIDE_PET,this.current_id);
         }
      }
      
      public function hidePet(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         if(this.rideID != 0)
         {
            _loc2_ = param1 ? true : false;
            this.role.info.horseId = this.arrRide[0];
            this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
            this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
            this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
            this.role.showHuman(_loc2_);
            this.role.showHeadTag(false);
            MainData.getInstance().userData.showRide = _loc2_;
            MainData.getInstance().userData.rideId = this.rideID;
            AppFacade.instance.sendNotification(NoticeConst.HERO_RIDE_INFO_CHANGE);
         }
      }
      
      public function demountPet() : void
      {
         this.rideBtn.visible = true;
         this.demountBtn.visible = false;
         this.role.info.horseId = this.current_id;
         this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
         this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
         this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
         this.role.showHuman(false);
         this.role.showHeadTag(false);
         MainData.getInstance().userData.showRide = false;
         MainData.getInstance().userData.rideId = 0;
         this.rideID = 0;
         AppFacade.instance.sendNotification(NoticeConst.HERO_RIDE_INFO_CHANGE);
         this.refreshPageData(this.arrRide);
      }
      
      public function setPet(param1:Object) : void
      {
         this.rideBtn.visible = false;
         this.demountBtn.visible = true;
         (this.role as DisplayObject).visible = true;
         this.rideID = int(param1);
         this.role.info.horseId = int(param1);
         this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
         this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
         this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
         this.role.showHuman(true);
         this.role.showHeadTag(false);
         MainData.getInstance().userData.showRide = true;
         this.showRid = 1;
         MainData.getInstance().userData.rideId = int(param1);
         AppFacade.instance.sendNotification(NoticeConst.HERO_RIDE_INFO_CHANGE);
         this.refreshPageData(this.arrRide);
      }
      
      public function showData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:XML = null;
         this.arrRide = param1.ridids;
         this.rideID = param1.cur_ride;
         this.showRid = param1.is_show;
         if(this.rideID != 0)
         {
            this.current_id = this.rideID;
         }
         else
         {
            this.current_id = this.arrRide[0];
         }
         this.currentPage = 1;
         if(param1.ridids.length == 0)
         {
            this.rideBtn.visible = true;
            this.demountBtn.visible = false;
            this.petName.text = "";
            this.sp.visible = false;
            this.allSp.visible = false;
            (this.role as DisplayObject).visible = false;
            this.refreshPageData(this.arrRide);
         }
         else
         {
            (this.role as DisplayObject).visible = true;
            if(param1.cur_ride == 0)
            {
               this.rideBtn.visible = true;
               this.demountBtn.visible = false;
               this.role.info.horseId = this.arrRide[0];
               this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
               this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
               this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
               this.role.showHuman(false);
               this.role.showHeadTag(false);
            }
            else
            {
               if(this.rideID == this.current_id)
               {
                  this.rideBtn.visible = false;
                  this.demountBtn.visible = true;
               }
               else
               {
                  this.rideBtn.visible = true;
                  this.demountBtn.visible = false;
               }
               if(param1.is_show == 0)
               {
                  this.role.info.horseId = this.rideID;
                  this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
                  this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
                  this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
                  this.role.showHuman(false);
                  this.role.showHeadTag(false);
               }
               else
               {
                  this.role.info.horseId = this.rideID;
                  this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
                  this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
                  this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
                  this.role.showHeadTag(false);
                  this.role.showHuman(true);
               }
               if(this.current_id == 14)
               {
                  this.role.y = 360;
               }
               else
               {
                  this.role.y = 317;
               }
               if(this.current_id == 30)
               {
                  this.role.x = 255;
               }
               else
               {
                  this.role.x = 315;
               }
            }
            this.pageBtn.init(this.currentPage,Math.ceil(this.arrRide.length / 4));
            this.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
            this.refreshPageData(this.arrRide);
            if(this.rideID != 0)
            {
               _loc3_ = XmlManager.mountsRidingHash[this.rideID];
            }
            else
            {
               _loc3_ = XmlManager.mountsRidingHash[this.arrRide[0]];
            }
            _loc2_ = _loc3_.@property;
            this.petName.text = _loc3_.@name;
            this.sp.visible = true;
            this.allSp.visible = true;
            this.showDress();
            this.showAllDress();
         }
      }
      
      private function refreshPageData(param1:Array) : void
      {
         var _loc3_:uint = 0;
         var _loc4_:XML = null;
         var _loc5_:RidItem = null;
         while(this.itemSp.numChildren > 0)
         {
            this.itemSp.removeChildAt(0);
         }
         this.itemArr = [];
         var _loc2_:uint = 0;
         while(_loc2_ < 4)
         {
            _loc3_ = (this.currentPage - 1) * 4 + _loc2_;
            if(param1[_loc3_])
            {
               _loc4_ = XmlManager.mountsRidingHash[param1[_loc3_]];
               _loc5_ = new RidItem();
               _loc5_.x = 20;
               _loc5_.y = 40 + 80 * _loc2_;
               _loc5_.cur_id = param1[_loc3_];
               if(param1[_loc3_] == this.rideID)
               {
                  _loc5_.setData(_loc4_,true);
               }
               else
               {
                  _loc5_.setData(_loc4_,false);
               }
               this.itemArr.push(_loc5_);
               _loc5_.addEventListener(MouseEvent.CLICK,this.itemHandler);
            }
            else
            {
               _loc5_ = new RidItem();
               _loc5_.x = 20;
               _loc5_.y = 40 + 80 * _loc2_;
            }
            this.itemSp.addChild(_loc5_);
            _loc2_++;
         }
         this.setSelecteBg(this.itemArr);
      }
      
      public function setSelecteBg(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            if(RidItem(param1[_loc2_]).cur_id == this.current_id)
            {
               RidItem(param1[_loc2_]).selectedbg.visible = true;
            }
            else
            {
               RidItem(param1[_loc2_]).selectedbg.visible = false;
            }
            _loc2_++;
         }
      }
      
      private function itemHandler(param1:MouseEvent) : void
      {
         this.current_id = param1.currentTarget.cur_id;
         var _loc2_:XML = XmlManager.mountsRidingHash[this.current_id];
         this.petName.text = _loc2_.@name;
         if(this.current_id == this.rideID)
         {
            if(this.rideID = this.current_id)
            {
               this.rideBtn.visible = false;
               this.demountBtn.visible = true;
            }
            else
            {
               this.rideBtn.visible = true;
               this.demountBtn.visible = false;
            }
            if(this.showRid == 0)
            {
               this.role.info.horseId = this.current_id;
               this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
               this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
               this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
               this.role.showHuman(false);
               this.role.showHeadTag(false);
            }
            else
            {
               this.role.info.horseId = this.current_id;
               this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
               this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
               this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
               this.role.showHeadTag(false);
               this.role.showHuman(true);
            }
         }
         else
         {
            this.rideBtn.visible = true;
            this.demountBtn.visible = false;
            this.role.info.horseId = this.current_id;
            this.role.info.roleTemplateID = GlobalDataManager.instance.heroInfo.roleTemplateID;
            this.role.info.dress = GlobalDataManager.instance.heroInfo.dress;
            this.role.setAvatar(12,this.role.info.horseId,this.role.info.dress,this.role.info.roleTemplateID);
            this.role.showHuman(false);
            this.role.showHeadTag(false);
         }
         if(this.current_id == 14)
         {
            this.role.y = 360;
         }
         else
         {
            this.role.y = 317;
         }
         if(this.current_id == 30)
         {
            this.role.x = 255;
         }
         else
         {
            this.role.x = 315;
         }
         this.setSelecteBg(this.itemArr);
         this.showDress();
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         this.currentPage = param1.currentPage;
         this.refreshPageData(this.arrRide);
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         var xml:XML;
         var arr:Array = null;
         var itemArr:Array = null;
         var len:int = 0;
         var i:int = 0;
         var ui:UISkin = null;
         var color:int = 0;
         var item:IBasicInterface = null;
         var item1:IBasicInterface = null;
         var star:UISkin = null;
         var data:Object = param1;
         var isSend:int = param2;
         this.freeTimes = data.freetimes;
         if(isSend == 1)
         {
            len = data.level % 10;
            if(data.level != 0 && len == 0)
            {
               len = 10;
            }
            if(data.level > this.level)
            {
               ui = UIManager.getUISkin("grainYellow");
               ui.x = 477;
               ui.y = 360;
               this.tab.addToTab(ui,2);
               TweenMax.to(ui,1,{
                  "x":(len - 1) * 45 + 27,
                  "y":315,
                  "onComplete":function():void
                  {
                     ui.dispose();
                  }
               });
            }
         }
         this.level = data.level;
         if(isSend == 1)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_FRESH__PROPERTY);
         }
         while(this.spStar.numChildren)
         {
            this.spStar.removeChildAt(0);
         }
         xml = XmlManager.getXml("mounts_riding").elements().(@level == data.level)[0];
         arr = String(xml.@item_num).split(",");
         itemArr = String(arr[0]).split("|");
         if(this.tab.selectedIndex == 2)
         {
            this.petName.x = 240;
            this.petName.text = xml.@name;
            color = int(ItemQualityInfo.getQualityColor(int(xml.@quality)));
            this.petName.textColor = color;
         }
         if(itemArr[0])
         {
            item = ItemManager.getInstance().getItemTemplate(itemArr[0]);
         }
         if(itemArr[1])
         {
            item1 = ItemManager.getInstance().getItemTemplate(itemArr[1]);
         }
         len = data.level % 10;
         if(data.level != 0 && len == 0)
         {
            len = 10;
         }
         i = 0;
         while(i < len)
         {
            star = UIManager.getUISkin("ride_redStar");
            star.x = 27 + i * 45;
            star.y = 315;
            this.spStar.addChild(star);
            i++;
         }
         if(xml.@exp == 0)
         {
            this.isFullLevel = true;
         }
         else
         {
            this.isFullLevel = false;
         }
         this.bar.updateProgressByVal(data.cur_exp,xml.@exp);
         this.txt_exp.text = String(data.cur_exp) + "/" + xml.@exp;
         this.commonBtn.setToolTip(StringUtil.substitute(Globalization.getString("ridePet.29"),this.freeTimes,xml.@free_exp));
         this.propBtn.setToolTip(StringUtil.substitute(Globalization.getString("ridePet.30"),arr[1],item.name,item1.name,xml.@item_exp));
         this.goldBtn.setToolTip(StringUtil.substitute(Globalization.getString("ridePet.31"),xml.@coin_num,xml.@coin_exp));
         this.primeBtn.setToolTip(StringUtil.substitute(Globalization.getString("ridePet.31"),xml.@vipcoin_num,xml.@vipcoin_exp));
         this.showRideInfo();
         this.showNextRideInfo();
      }
      
      private function showRideInfo() : void
      {
         var xml:XML = null;
         var property:String = null;
         var arr:Array = null;
         var len:int = 0;
         var strValue:String = null;
         var agiValue:String = null;
         var intValue:String = null;
         var hasPro:Boolean = false;
         var phyAtt:String = null;
         var magAtt:String = null;
         var kilAtt:String = null;
         var phyDef:String = null;
         var magDef:String = null;
         var kilDef:String = null;
         var life:String = null;
         var hasBody:Boolean = false;
         var nou_phyAtt:String = null;
         var nou_magAtt:String = null;
         var nou_kilAtt:String = null;
         var nou_phyDef:String = null;
         var nou_magDef:String = null;
         var nou_kilDef:String = null;
         var hasInborn:Boolean = false;
         var i:int = 0;
         var line1:UISkin = null;
         var propertyInfo:Array = null;
         var h1:Number = NaN;
         var h2:Number = NaN;
         var posX:Number = NaN;
         while(this.spRide.numChildren > 0)
         {
            this.spRide.removeChildAt(0);
         }
         this.h = 0;
         this.h += 0;
         xml = XmlManager.getXml("mounts_riding").elements().(@level == level)[0];
         property = xml.@property;
         arr = property.split(",");
         len = int(arr.length);
         strValue = "";
         agiValue = "";
         intValue = "";
         hasPro = false;
         phyAtt = "";
         magAtt = "";
         kilAtt = "";
         phyDef = "";
         magDef = "";
         kilDef = "";
         life = "";
         hasBody = false;
         nou_phyAtt = "";
         nou_magAtt = "";
         nou_kilAtt = "";
         nou_phyDef = "";
         nou_magDef = "";
         nou_kilDef = "";
         hasInborn = false;
         i = 0;
         while(i < len)
         {
            propertyInfo = arr[i].split("|");
            switch(int(propertyInfo[0]))
            {
               case AffixType.type1:
                  hasBody = true;
                  life = int(propertyInfo[1]) + "";
                  break;
               case AffixType.type3:
                  hasPro = true;
                  strValue = int(propertyInfo[1]) / 100 + "";
                  break;
               case AffixType.type43:
                  hasPro = true;
                  strValue = int(propertyInfo[1]) / 10000 + "%";
                  break;
               case AffixType.type4:
                  hasPro = true;
                  agiValue += int(propertyInfo[1]) / 100 + "";
                  break;
               case AffixType.type44:
                  hasPro = true;
                  agiValue = int(propertyInfo[1]) / 10000 + "%";
                  break;
               case AffixType.type5:
                  hasPro = true;
                  intValue += int(propertyInfo[1]) / 100;
                  break;
               case AffixType.type45:
                  hasPro = true;
                  intValue = int(propertyInfo[1]) / 10000 + "%";
                  break;
               case AffixType.type6:
                  hasBody = true;
                  phyAtt += int(propertyInfo[1]);
                  break;
               case AffixType.type7:
                  hasBody = true;
                  kilAtt += int(propertyInfo[1]);
                  break;
               case AffixType.type8:
                  hasBody = true;
                  magAtt += int(propertyInfo[1]);
                  break;
               case AffixType.type9:
                  hasBody = true;
                  phyDef += int(propertyInfo[1]);
                  break;
               case AffixType.type10:
                  hasBody = true;
                  kilDef += int(propertyInfo[1]);
                  break;
               case AffixType.type11:
                  hasBody = true;
                  magDef += int(propertyInfo[1]);
                  break;
               case AffixType.type35:
                  hasInborn = true;
                  nou_phyAtt += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type36:
                  hasInborn = true;
                  nou_phyDef += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type37:
                  hasInborn = true;
                  nou_kilAtt += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type38:
                  hasInborn = true;
                  nou_kilDef += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type39:
                  hasInborn = true;
                  nou_magAtt += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type40:
                  hasInborn = true;
                  nou_magDef += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
            }
            i++;
         }
         if(hasPro)
         {
            this.h += this.addRideItem(Globalization.getString("infoMc.41"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 10;
            strValue != "" && (this.h = this.h + (this.addRideItem(Globalization.getString("infoMc.36") + "<font color=\'#00ff00\'>+" + strValue + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            agiValue != "" && (this.h = this.h + (this.addRideItem(Globalization.getString("infoMc.38") + "<font color=\'#00ff00\'>+" + agiValue + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            intValue != "" && (this.h = this.h + (this.addRideItem(Globalization.getString("infoMc.37") + "<font color=\'#00ff00\'>+" + intValue + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
         if(hasInborn)
         {
            this.h += this.addRideItem(Globalization.getString("infoMc.42"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 10;
            h1 = this.h;
            h2 = this.h;
            nou_phyAtt != "" && (h1 = h1 + (this.addRideItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + nou_phyAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            nou_kilAtt != "" && (h1 = h1 + (this.addRideItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + nou_kilAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            nou_magAtt != "" && (h1 = h1 + (this.addRideItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + nou_magAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            posX = h1 == this.h ? 20 : 100;
            nou_phyDef != "" && (h2 = h2 + (this.addRideItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + nou_phyDef + "</font>",posX,h2,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            nou_kilDef != "" && (h2 = h2 + (this.addRideItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + nou_kilDef + "</font>",posX,h2,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            nou_magDef != "" && (h2 = h2 + (this.addRideItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + nou_magDef + "</font>",posX,h2,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            this.h = h1 > h2 ? h1 : h2;
         }
         if(hasBody)
         {
            h1 = this.h + 20;
            h2 = this.h;
            phyAtt != "" && (h1 = h1 + (this.addRideItem(Globalization.getString("Strengthen.37") + "<font color=\'#00ff00\'>+" + phyAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            kilAtt != "" && (h1 = h1 + (this.addRideItem(Globalization.getString("Strengthen.38") + "<font color=\'#00ff00\'>+" + kilAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            magAtt != "" && (h1 = h1 + (this.addRideItem(Globalization.getString("Strengthen.39") + "<font color=\'#00ff00\'>+" + magAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            phyDef != "" && (h1 = h1 + (this.addRideItem(Globalization.getString("Strengthen.40") + "<font color=\'#00ff00\'>+" + phyDef + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            kilDef != "" && (h1 = h1 + (this.addRideItem(Globalization.getString("Strengthen.41") + "<font color=\'#00ff00\'>+" + kilDef + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            magDef != "" && (h1 = h1 + (this.addRideItem(Globalization.getString("Strengthen.42") + "<font color=\'#00ff00\'>+" + magDef + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            this.h = h1 > h2 ? h1 : h2;
            life != "" && (this.h = this.h + (this.addRideItem(Globalization.getString("Strengthen.36") + "<font color=\'#00ff00\'>+" + life + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
      }
      
      private function addRideItem(param1:String, param2:int, param3:int, param4:TextFormat, param5:uint = 0, param6:Boolean = false, param7:int = 0, param8:Boolean = false, param9:Number = 180) : Label
      {
         param4.leading = param7;
         var _loc10_:Label = new Label("",param4,[]);
         param4.leading = 0;
         if(param5)
         {
            _loc10_.textColor = param5;
         }
         _loc10_.multiline = param6;
         _loc10_.wordWrap = param6;
         _loc10_.selectable = false;
         _loc10_.width = param9 - 5;
         _loc10_.htmlText = param1;
         this.spRide.addChild(_loc10_);
         _loc10_.x = param2;
         _loc10_.y = param3;
         _loc10_.height = _loc10_.textHeight;
         return _loc10_;
      }
      
      private function showNextRideInfo() : void
      {
         var xmlList:XMLList;
         var property:String;
         var arr:Array;
         var len:int;
         var strValue:String;
         var agiValue:String;
         var intValue:String;
         var hasPro:Boolean;
         var phyAtt:String;
         var magAtt:String;
         var kilAtt:String;
         var phyDef:String;
         var magDef:String;
         var kilDef:String;
         var life:String;
         var hasBody:Boolean;
         var nou_phyAtt:String;
         var nou_magAtt:String;
         var nou_kilAtt:String;
         var nou_phyDef:String;
         var nou_magDef:String;
         var nou_kilDef:String;
         var hasInborn:Boolean;
         var i:int;
         var line1:UISkin = null;
         var xml:XML = null;
         var propertyInfo:Array = null;
         var h1:Number = NaN;
         var h2:Number = NaN;
         var posX:Number = NaN;
         while(this.spAllRide.numChildren > 0)
         {
            this.spAllRide.removeChildAt(0);
         }
         this.h = 0;
         this.h += 0;
         xmlList = XmlManager.getXml("mounts_riding").children();
         if(xmlList.length() - 1 == this.level)
         {
            xml = XmlManager.getXml("mounts_riding").elements().(@level == level)[0];
         }
         else
         {
            xml = XmlManager.getXml("mounts_riding").elements().(@level == level + 1)[0];
         }
         property = xml.@property;
         arr = property.split(",");
         len = int(arr.length);
         strValue = "";
         agiValue = "";
         intValue = "";
         hasPro = false;
         phyAtt = "";
         magAtt = "";
         kilAtt = "";
         phyDef = "";
         magDef = "";
         kilDef = "";
         life = "";
         hasBody = false;
         nou_phyAtt = "";
         nou_magAtt = "";
         nou_kilAtt = "";
         nou_phyDef = "";
         nou_magDef = "";
         nou_kilDef = "";
         hasInborn = false;
         i = 0;
         while(i < len)
         {
            propertyInfo = arr[i].split("|");
            switch(int(propertyInfo[0]))
            {
               case AffixType.type1:
                  hasBody = true;
                  life = int(propertyInfo[1]) + "";
                  break;
               case AffixType.type3:
                  hasPro = true;
                  strValue = int(propertyInfo[1]) / 100 + "";
                  break;
               case AffixType.type43:
                  hasPro = true;
                  strValue = int(propertyInfo[1]) / 10000 + "%";
                  break;
               case AffixType.type4:
                  hasPro = true;
                  agiValue += int(propertyInfo[1]) / 100 + "";
                  break;
               case AffixType.type44:
                  hasPro = true;
                  agiValue = int(propertyInfo[1]) / 10000 + "%";
                  break;
               case AffixType.type5:
                  hasPro = true;
                  intValue += int(propertyInfo[1]) / 100;
                  break;
               case AffixType.type45:
                  hasPro = true;
                  intValue = int(propertyInfo[1]) / 10000 + "%";
                  break;
               case AffixType.type6:
                  hasBody = true;
                  phyAtt += int(propertyInfo[1]);
                  break;
               case AffixType.type7:
                  hasBody = true;
                  kilAtt += int(propertyInfo[1]);
                  break;
               case AffixType.type8:
                  hasBody = true;
                  magAtt += int(propertyInfo[1]);
                  break;
               case AffixType.type9:
                  hasBody = true;
                  phyDef += int(propertyInfo[1]);
                  break;
               case AffixType.type10:
                  hasBody = true;
                  kilDef += int(propertyInfo[1]);
                  break;
               case AffixType.type11:
                  hasBody = true;
                  magDef += int(propertyInfo[1]);
                  break;
               case AffixType.type35:
                  hasInborn = true;
                  nou_phyAtt += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type36:
                  hasInborn = true;
                  nou_phyDef += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type37:
                  hasInborn = true;
                  nou_kilAtt += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type38:
                  hasInborn = true;
                  nou_kilDef += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type39:
                  hasInborn = true;
                  nou_magAtt += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
                  break;
               case AffixType.type40:
                  hasInborn = true;
                  nou_magDef += NumberHelper.getNumberString(int(propertyInfo[1]) / 10000,4);
            }
            i++;
         }
         if(hasPro)
         {
            this.h += this.addNextItem(Globalization.getString("infoMc.41"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 10;
            strValue != "" && (this.h = this.h + (this.addNextItem(Globalization.getString("infoMc.36") + "<font color=\'#00ff00\'>+" + strValue + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            agiValue != "" && (this.h = this.h + (this.addNextItem(Globalization.getString("infoMc.38") + "<font color=\'#00ff00\'>+" + agiValue + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            intValue != "" && (this.h = this.h + (this.addNextItem(Globalization.getString("infoMc.37") + "<font color=\'#00ff00\'>+" + intValue + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
         if(hasInborn)
         {
            this.h += this.addNextItem(Globalization.getString("infoMc.42"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 10;
            h1 = this.h;
            h2 = this.h;
            nou_phyAtt != "" && (h1 = h1 + (this.addNextItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + nou_phyAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            nou_kilAtt != "" && (h1 = h1 + (this.addNextItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + nou_kilAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            nou_magAtt != "" && (h1 = h1 + (this.addNextItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + nou_magAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            posX = h1 == this.h ? 20 : 100;
            nou_phyDef != "" && (h2 = h2 + (this.addNextItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + nou_phyDef + "</font>",posX,h2,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            nou_kilDef != "" && (h2 = h2 + (this.addNextItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + nou_kilDef + "</font>",posX,h2,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            nou_magDef != "" && (h2 = h2 + (this.addNextItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + nou_magDef + "</font>",posX,h2,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            this.h = h1 > h2 ? h1 : h2;
         }
         if(hasBody)
         {
            h1 = this.h + 20;
            h2 = this.h;
            phyAtt != "" && (h1 = h1 + (this.addNextItem(Globalization.getString("Strengthen.37") + "<font color=\'#00ff00\'>+" + phyAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            kilAtt != "" && (h1 = h1 + (this.addNextItem(Globalization.getString("Strengthen.38") + "<font color=\'#00ff00\'>+" + kilAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            magAtt != "" && (h1 = h1 + (this.addNextItem(Globalization.getString("Strengthen.39") + "<font color=\'#00ff00\'>+" + magAtt + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            phyDef != "" && (h1 = h1 + (this.addNextItem(Globalization.getString("Strengthen.40") + "<font color=\'#00ff00\'>+" + phyDef + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            kilDef != "" && (h1 = h1 + (this.addNextItem(Globalization.getString("Strengthen.41") + "<font color=\'#00ff00\'>+" + kilDef + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            magDef != "" && (h1 = h1 + (this.addNextItem(Globalization.getString("Strengthen.42") + "<font color=\'#00ff00\'>+" + magDef + "</font>",20,h1,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            this.h = h1 > h2 ? h1 : h2;
            life != "" && (this.h = this.h + (this.addNextItem(Globalization.getString("Strengthen.36") + "<font color=\'#00ff00\'>+" + life + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
      }
      
      private function addNextItem(param1:String, param2:int, param3:int, param4:TextFormat, param5:uint = 0, param6:Boolean = false, param7:int = 0, param8:Boolean = false, param9:Number = 180) : Label
      {
         param4.leading = param7;
         var _loc10_:Label = new Label("",param4,[]);
         param4.leading = 0;
         if(param5)
         {
            _loc10_.textColor = param5;
         }
         _loc10_.multiline = param6;
         _loc10_.wordWrap = param6;
         _loc10_.selectable = false;
         _loc10_.width = param9 - 5;
         _loc10_.htmlText = param1;
         this.spAllRide.addChild(_loc10_);
         _loc10_.x = param2;
         _loc10_.y = param3;
         _loc10_.height = _loc10_.textHeight;
         return _loc10_;
      }
      
      private function showDress() : void
      {
         var _loc24_:UISkin = null;
         var _loc25_:XML = null;
         var _loc26_:Array = null;
         var _loc27_:Number = NaN;
         var _loc28_:Number = NaN;
         var _loc29_:Number = NaN;
         while(this.sp.numChildren > 0)
         {
            this.sp.removeChildAt(0);
         }
         this.h = 0;
         this.h += 0;
         if(this.current_id == 0)
         {
            _loc25_ = XmlManager.mountsRidingHash[this.arrRide[0]];
         }
         else
         {
            _loc25_ = XmlManager.mountsRidingHash[this.current_id];
         }
         var _loc1_:String = _loc25_.@property;
         var _loc2_:Array = _loc1_.split(",");
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:String = "";
         var _loc5_:String = "";
         var _loc6_:String = "";
         var _loc7_:Boolean = false;
         var _loc8_:String = "";
         var _loc9_:String = "";
         var _loc10_:String = "";
         var _loc11_:String = "";
         var _loc12_:String = "";
         var _loc13_:String = "";
         var _loc14_:String = "";
         var _loc15_:Boolean = false;
         var _loc16_:String = "";
         var _loc17_:String = "";
         var _loc18_:String = "";
         var _loc19_:String = "";
         var _loc20_:String = "";
         var _loc21_:String = "";
         var _loc22_:Boolean = false;
         var _loc23_:int = 0;
         while(_loc23_ < _loc3_)
         {
            _loc26_ = _loc2_[_loc23_].split("|");
            switch(int(_loc26_[0]))
            {
               case AffixType.type1:
                  _loc15_ = true;
                  _loc14_ = int(_loc26_[1]) + "";
                  break;
               case AffixType.type3:
                  _loc7_ = true;
                  _loc4_ = int(_loc26_[1]) / 100 + "";
                  break;
               case AffixType.type43:
                  _loc7_ = true;
                  _loc4_ = int(_loc26_[1]) / 10000 + "%";
                  break;
               case AffixType.type4:
                  _loc7_ = true;
                  _loc5_ += int(_loc26_[1]) / 100 + "";
                  break;
               case AffixType.type44:
                  _loc7_ = true;
                  _loc5_ = int(_loc26_[1]) / 10000 + "%";
                  break;
               case AffixType.type5:
                  _loc7_ = true;
                  _loc6_ += int(_loc26_[1]) / 100;
                  break;
               case AffixType.type45:
                  _loc7_ = true;
                  _loc6_ = int(_loc26_[1]) / 10000 + "%";
                  break;
               case AffixType.type6:
                  _loc15_ = true;
                  _loc8_ += int(_loc26_[1]);
                  break;
               case AffixType.type7:
                  _loc15_ = true;
                  _loc10_ += int(_loc26_[1]);
                  break;
               case AffixType.type8:
                  _loc15_ = true;
                  _loc9_ += int(_loc26_[1]);
                  break;
               case AffixType.type9:
                  _loc15_ = true;
                  _loc11_ += int(_loc26_[1]);
                  break;
               case AffixType.type10:
                  _loc15_ = true;
                  _loc13_ += int(_loc26_[1]);
                  break;
               case AffixType.type11:
                  _loc15_ = true;
                  _loc12_ += int(_loc26_[1]);
                  break;
               case AffixType.type35:
                  _loc22_ = true;
                  _loc16_ += NumberHelper.getNumberString(int(_loc26_[1]) / 10000,4);
                  break;
               case AffixType.type36:
                  _loc22_ = true;
                  _loc19_ += NumberHelper.getNumberString(int(_loc26_[1]) / 10000,4);
                  break;
               case AffixType.type37:
                  _loc22_ = true;
                  _loc18_ += NumberHelper.getNumberString(int(_loc26_[1]) / 10000,4);
                  break;
               case AffixType.type38:
                  _loc22_ = true;
                  _loc21_ += NumberHelper.getNumberString(int(_loc26_[1]) / 10000,4);
                  break;
               case AffixType.type39:
                  _loc22_ = true;
                  _loc17_ += NumberHelper.getNumberString(int(_loc26_[1]) / 10000,4);
                  break;
               case AffixType.type40:
                  _loc22_ = true;
                  _loc20_ += NumberHelper.getNumberString(int(_loc26_[1]) / 10000,4);
            }
            _loc23_++;
         }
         if(_loc7_)
         {
            this.h += this.addItem(Globalization.getString("infoMc.41"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 10;
            _loc4_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.36") + "<font color=\'#00ff00\'>+" + _loc4_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            _loc5_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.38") + "<font color=\'#00ff00\'>+" + _loc5_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            _loc6_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("infoMc.37") + "<font color=\'#00ff00\'>+" + _loc6_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
         if(_loc22_)
         {
            this.h += this.addItem(Globalization.getString("infoMc.42"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 10;
            _loc27_ = this.h;
            _loc28_ = this.h;
            _loc27_ = _loc27_ + (this.addItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + _loc16_ + "</font>",20,_loc27_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc16_ != "" && (_loc27_);
            _loc27_ = _loc27_ + (this.addItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + _loc18_ + "</font>",20,_loc27_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc18_ != "" && (_loc27_);
            _loc27_ = _loc27_ + (this.addItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + _loc17_ + "</font>",20,_loc27_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc17_ != "" && (_loc27_);
            _loc29_ = _loc27_ == this.h ? 20 : 100;
            _loc28_ = _loc28_ + (this.addItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + _loc19_ + "</font>",_loc29_,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc19_ != "" && (_loc28_);
            _loc28_ = _loc28_ + (this.addItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + _loc21_ + "</font>",_loc29_,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc21_ != "" && (_loc28_);
            _loc28_ = _loc28_ + (this.addItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + _loc20_ + "</font>",_loc29_,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc20_ != "" && (_loc28_);
            this.h = _loc27_ > _loc28_ ? _loc27_ : _loc28_;
         }
         if(_loc15_)
         {
            _loc27_ = this.h + 20;
            _loc28_ = this.h;
            _loc27_ = _loc27_ + (this.addItem(Globalization.getString("Strengthen.37") + "<font color=\'#00ff00\'>+" + _loc8_ + "</font>",20,_loc27_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc8_ != "" && (_loc27_);
            _loc27_ = _loc27_ + (this.addItem(Globalization.getString("Strengthen.38") + "<font color=\'#00ff00\'>+" + _loc10_ + "</font>",20,_loc27_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc10_ != "" && (_loc27_);
            _loc27_ = _loc27_ + (this.addItem(Globalization.getString("Strengthen.39") + "<font color=\'#00ff00\'>+" + _loc9_ + "</font>",20,_loc27_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc9_ != "" && (_loc27_);
            _loc27_ = _loc27_ + (this.addItem(Globalization.getString("Strengthen.40") + "<font color=\'#00ff00\'>+" + _loc11_ + "</font>",20,_loc27_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc11_ != "" && (_loc27_);
            _loc27_ = _loc27_ + (this.addItem(Globalization.getString("Strengthen.41") + "<font color=\'#00ff00\'>+" + _loc13_ + "</font>",20,_loc27_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc13_ != "" && (_loc27_);
            _loc27_ = _loc27_ + (this.addItem(Globalization.getString("Strengthen.42") + "<font color=\'#00ff00\'>+" + _loc12_ + "</font>",20,_loc27_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc12_ != "" && (_loc27_);
            this.h = _loc27_ > _loc28_ ? _loc27_ : _loc28_;
            _loc14_ != "" && (this.h = this.h + (this.addItem(Globalization.getString("Strengthen.36") + "<font color=\'#00ff00\'>+" + _loc14_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
      }
      
      private function addItem(param1:String, param2:int, param3:int, param4:TextFormat, param5:uint = 0, param6:Boolean = false, param7:int = 0, param8:Boolean = false, param9:Number = 180) : Label
      {
         param4.leading = param7;
         var _loc10_:Label = new Label("",param4,[]);
         param4.leading = 0;
         if(param5)
         {
            _loc10_.textColor = param5;
         }
         _loc10_.multiline = param6;
         _loc10_.wordWrap = param6;
         _loc10_.selectable = false;
         _loc10_.width = param9 - 5;
         _loc10_.htmlText = param1;
         this.sp.addChild(_loc10_);
         _loc10_.x = param2;
         _loc10_.y = param3;
         _loc10_.height = _loc10_.textHeight;
         return _loc10_;
      }
      
      public function showAllDress() : void
      {
         var _loc21_:UISkin = null;
         var _loc22_:XML = null;
         var _loc23_:String = null;
         var _loc24_:Array = null;
         var _loc25_:int = 0;
         var _loc26_:int = 0;
         var _loc27_:Array = null;
         var _loc28_:Number = NaN;
         var _loc29_:Number = NaN;
         var _loc30_:Number = NaN;
         while(this.allSp.numChildren > 0)
         {
            this.allSp.removeChildAt(0);
         }
         this.h = 0;
         this.h += 0;
         var _loc1_:String = "";
         var _loc2_:String = "";
         var _loc3_:String = "";
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:Boolean = false;
         var _loc13_:String = "";
         var _loc14_:String = "";
         var _loc15_:String = "";
         var _loc16_:String = "";
         var _loc17_:String = "";
         var _loc18_:String = "";
         var _loc19_:Boolean = false;
         var _loc20_:int = 0;
         while(_loc20_ < this.arrRide.length)
         {
            _loc22_ = XmlManager.mountsRidingHash[this.arrRide[_loc20_]];
            _loc23_ = _loc22_.@property;
            _loc24_ = _loc23_.split(",");
            _loc25_ = int(_loc24_.length);
            _loc26_ = 0;
            while(_loc26_ < _loc25_)
            {
               _loc27_ = _loc24_[_loc26_].split("|");
               switch(int(_loc27_[0]))
               {
                  case AffixType.type1:
                     _loc12_ = true;
                     _loc11_ += int(_loc27_[1]);
                     break;
                  case AffixType.type3:
                     _loc4_ = true;
                     _loc1_ = int(_loc27_[1]) / 100 + "";
                     break;
                  case AffixType.type43:
                     _loc4_ = true;
                     _loc1_ = int(_loc27_[1]) / 10000 + "%";
                     break;
                  case AffixType.type4:
                     _loc4_ = true;
                     _loc2_ += int(_loc27_[1]) / 100 + "";
                     break;
                  case AffixType.type44:
                     _loc4_ = true;
                     _loc2_ = int(_loc27_[1]) / 10000 + "%";
                     break;
                  case AffixType.type5:
                     _loc4_ = true;
                     _loc3_ += int(_loc27_[1]) / 100;
                     break;
                  case AffixType.type45:
                     _loc4_ = true;
                     _loc3_ = int(_loc27_[1]) / 10000 + "%";
                     break;
                  case AffixType.type6:
                     _loc12_ = true;
                     _loc5_ += int(_loc27_[1]);
                     break;
                  case AffixType.type7:
                     _loc12_ = true;
                     _loc7_ += int(_loc27_[1]);
                     break;
                  case AffixType.type8:
                     _loc12_ = true;
                     _loc6_ += int(_loc27_[1]);
                     break;
                  case AffixType.type9:
                     _loc12_ = true;
                     _loc8_ += int(_loc27_[1]);
                     break;
                  case AffixType.type10:
                     _loc12_ = true;
                     _loc10_ += int(_loc27_[1]);
                     break;
                  case AffixType.type11:
                     _loc12_ = true;
                     _loc9_ += int(_loc27_[1]);
                     break;
                  case AffixType.type35:
                     _loc19_ = true;
                     _loc13_ += NumberHelper.getNumberString(int(_loc27_[1]) / 10000,4);
                     break;
                  case AffixType.type36:
                     _loc19_ = true;
                     _loc16_ += NumberHelper.getNumberString(int(_loc27_[1]) / 10000,4);
                     break;
                  case AffixType.type37:
                     _loc19_ = true;
                     _loc15_ += NumberHelper.getNumberString(int(_loc27_[1]) / 10000,4);
                     break;
                  case AffixType.type38:
                     _loc19_ = true;
                     _loc18_ += NumberHelper.getNumberString(int(_loc27_[1]) / 10000,4);
                     break;
                  case AffixType.type39:
                     _loc19_ = true;
                     _loc14_ += NumberHelper.getNumberString(int(_loc27_[1]) / 10000,4);
                     break;
                  case AffixType.type40:
                     _loc19_ = true;
                     _loc17_ += NumberHelper.getNumberString(int(_loc27_[1]) / 10000,4);
               }
               _loc26_++;
            }
            _loc20_++;
         }
         if(_loc4_)
         {
            this.h += this.addItem(Globalization.getString("infoMc.41"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 10;
            _loc1_ != "" && (this.h = this.h + (this.addAllItem(Globalization.getString("infoMc.36") + "<font color=\'#00ff00\'>+" + _loc1_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            _loc2_ != "" && (this.h = this.h + (this.addAllItem(Globalization.getString("infoMc.38") + "<font color=\'#00ff00\'>+" + _loc2_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
            _loc3_ != "" && (this.h = this.h + (this.addAllItem(Globalization.getString("infoMc.37") + "<font color=\'#00ff00\'>+" + _loc3_ + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
         if(_loc19_)
         {
            this.h += this.addAllItem(Globalization.getString("infoMc.42"),5,this.h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 10;
            _loc28_ = this.h;
            _loc29_ = this.h;
            _loc28_ = _loc28_ + (this.addAllItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + _loc13_ + "</font>",20,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc13_ != "" && (_loc28_);
            _loc28_ = _loc28_ + (this.addAllItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + _loc15_ + "</font>",20,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc15_ != "" && (_loc28_);
            _loc28_ = _loc28_ + (this.addAllItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + _loc14_ + "</font>",20,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc14_ != "" && (_loc28_);
            _loc30_ = _loc28_ == this.h ? 20 : 100;
            _loc29_ = _loc29_ + (this.addAllItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + _loc16_ + "</font>",_loc30_,_loc29_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc16_ != "" && (_loc29_);
            _loc29_ = _loc29_ + (this.addAllItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + _loc18_ + "</font>",_loc30_,_loc29_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc18_ != "" && (_loc29_);
            _loc29_ = _loc29_ + (this.addAllItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + _loc17_ + "</font>",_loc30_,_loc29_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            _loc17_ != "" && (_loc29_);
            this.h = _loc28_ > _loc29_ ? _loc28_ : _loc29_;
         }
         if(_loc12_)
         {
            _loc28_ = this.h + 20;
            _loc29_ = this.h;
            _loc28_ = _loc28_ + (this.addAllItem(Globalization.getString("Strengthen.37") + "<font color=\'#00ff00\'>+" + String(_loc5_) + "</font>",20,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            String(_loc5_) != "" && (_loc28_);
            _loc28_ = _loc28_ + (this.addAllItem(Globalization.getString("Strengthen.38") + "<font color=\'#00ff00\'>+" + String(_loc7_) + "</font>",20,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            String(_loc7_) != "" && (_loc28_);
            _loc28_ = _loc28_ + (this.addAllItem(Globalization.getString("Strengthen.39") + "<font color=\'#00ff00\'>+" + String(_loc6_) + "</font>",20,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            String(_loc6_) != "" && (_loc28_);
            _loc28_ = _loc28_ + (this.addAllItem(Globalization.getString("Strengthen.40") + "<font color=\'#00ff00\'>+" + String(_loc8_) + "</font>",20,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            String(_loc8_) != "" && (_loc28_);
            _loc28_ = _loc28_ + (this.addAllItem(Globalization.getString("Strengthen.41") + "<font color=\'#00ff00\'>+" + String(_loc10_) + "</font>",20,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            String(_loc10_) != "" && (_loc28_);
            _loc28_ = _loc28_ + (this.addAllItem(Globalization.getString("Strengthen.42") + "<font color=\'#00ff00\'>+" + String(_loc9_) + "</font>",20,_loc28_,TextFormatLib.format_0xFFB932_12px).textHeight + 5);
            String(_loc9_) != "" && (_loc28_);
            this.h = _loc28_ > _loc29_ ? _loc28_ : _loc29_;
            String(_loc11_) != "" && (this.h = this.h + (this.addAllItem(Globalization.getString("Strengthen.36") + "<font color=\'#00ff00\'>+" + String(_loc11_) + "</font>",20,this.h,TextFormatLib.format_0xFFB932_12px).textHeight + 5));
         }
      }
      
      private function addAllItem(param1:String, param2:int, param3:int, param4:TextFormat, param5:uint = 0, param6:Boolean = false, param7:int = 0, param8:Boolean = false, param9:Number = 180) : Label
      {
         param4.leading = param7;
         var _loc10_:Label = new Label("",param4,[]);
         param4.leading = 0;
         if(param5)
         {
            _loc10_.textColor = param5;
         }
         _loc10_.multiline = param6;
         _loc10_.wordWrap = param6;
         _loc10_.selectable = false;
         _loc10_.width = param9 - 5;
         _loc10_.htmlText = param1;
         this.allSp.addChild(_loc10_);
         _loc10_.x = param2;
         _loc10_.y = param3;
         _loc10_.height = _loc10_.textHeight;
         return _loc10_;
      }
      
      override public function dispose() : void
      {
         MainData.getInstance().rideDecorationData.lockid = [];
         AppFacade.instance.sendNotification(NoticeConst.REFRESH_ALL_HERO_PROPERTY);
         super.dispose();
         AppFacade.instance.removeMediator(RidPetWindowMediator.NAME);
         AppFacade.instance.removeMediator(DecorationMediator.NAME);
      }
   }
}

