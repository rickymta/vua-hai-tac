package friend.view
{
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   import friend.mediators.*;
   import friend.view.component.*;
   import friend.vo.*;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.user.*;
   import game.events.PageNavigatorEvent;
   import game.manager.*;
   import game.mvc.*;
   import game.mvc.module.ModuleManager;
   import mmo.*;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.*;
   import mmo.ui.control.button.*;
   import mmo.ui.control.label.*;
   import mmo.ui.control.menu.*;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mmo.ui.control.tab.*;
   import mmo.ui.control.window.*;
   import mmo.ui.event.*;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FriendWindow extends PopUpWindow
   {
      
      public static const NAME:String = "FriendWindow";
      
      public var nameTF:Label;
      
      public var showFriendsCb:CheckBox;
      
      public var recommendBtn:Button;
      
      public var addFriendBtn:Button;
      
      public var tabBar:TabPane;
      
      private var renderY:int = 98;
      
      private var renderHeight:int = 28;
      
      private var friendArr:Array;
      
      private var friendList:FriendList;
      
      private var maxFriend:int = 200;
      
      private var friendRender:FriendsItemRender;
      
      private var selectTabIndex:int = 0;
      
      private var headUrl:String;
      
      private var pageNavigator:PageNavigatorEnhance;
      
      public var selectBG:UISkin;
      
      private var headbitmap:Bitmap;
      
      private var noFriendTF:Label;
      
      private var noBlackTF:Label;
      
      private var recommendWin:RecommendWindow;
      
      public function FriendWindow()
      {
         var _loc3_:FriendsItemRender = null;
         var _loc6_:int = 0;
         super(200,480);
         this.isLive = true;
         this.allowDrag = true;
         this.setTitleImageData(UIManager.getUISkin("title_friend").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("formation_bg");
         _loc1_.x = 10;
         _loc1_.y = 3;
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc2_.x = 60;
         _loc2_.y = 5;
         _loc2_.height = 25;
         _loc2_.width = 125;
         pane.addChild(_loc2_);
         this.friendArr = [];
         this.friendList = new FriendList();
         this.nameTF = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.nameTF.width = 110;
         this.nameTF.x = 72;
         this.nameTF.y = 8;
         pane.addChild(this.nameTF);
         this.showFriendsCb = new CheckBox(Globalization.lixianhaoyou,TextFormatLib.format_0xFFED89_12px);
         this.showFriendsCb.x = 72;
         this.showFriendsCb.y = 35;
         this.showFriendsCb.textFilters = [FilterLib.glow_0x272727];
         this.showFriendsCb.addEventListener(ButtonEvent.Button_Update,this.onCheckHandler);
         pane.addChild(this.showFriendsCb);
         this.recommendBtn = new Button(Globalization.getString("friend.23"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.recommendBtn.x = 15;
         this.recommendBtn.y = 415;
         this.recommendBtn.setTextOffset(0,-2);
         pane.addChild(this.recommendBtn);
         this.addFriendBtn = new Button(Globalization.tianjiahaoyou,null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.addFriendBtn.x = 105;
         this.addFriendBtn.y = 415;
         this.addFriendBtn.setTextOffset(0,-2);
         pane.addChild(this.addFriendBtn);
         var _loc4_:UISkin = UIManager.getUISkin("tab_bg");
         _loc4_.x = -2;
         _loc4_.y = 68;
         _loc4_.width = 160;
         pane.addChild(_loc4_);
         this.tabBar = new TabPane([Globalization.wodehaoyou,Globalization.heimingdan],0,70);
         this.tabBar.y = this.tabBar.height;
         this.tabBar.x = 5;
         this.tabBar.y = 85;
         this.tabBar.addEventListener(MouseEvent.CLICK,this.onTabBarClick);
         pane.addChild(this.tabBar);
         var _loc5_:UISkin = UIManager.getUISkin("group_bg");
         _loc5_.x = 2;
         _loc5_.y = 90;
         _loc5_.width = 185;
         _loc5_.height = 320;
         pane.addChild(_loc5_);
         this.selectBG = UIManager.getUISkin("select_mask");
         this.selectBG.width = 174;
         this.selectBG.height = 28;
         this.selectBG.visible = false;
         pane.addChild(this.selectBG);
         while(_loc6_ < 10)
         {
            _loc3_ = new FriendsItemRender();
            _loc3_.x = 8;
            _loc3_.y = this.renderY + _loc6_ * this.renderHeight;
            pane.addChild(_loc3_);
            _loc3_.visible = false;
            this.friendArr[this.friendArr.length] = _loc3_;
            _loc6_ += 1;
         }
         this.pageNavigator = new PageNavigatorEnhance();
         this.pageNavigator.x = 45;
         this.pageNavigator.y = 382;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         pane.addChild(this.pageNavigator);
         this.noFriendTF = new Label(Globalization.noFriend,TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.noFriendTF.x = 55;
         this.noFriendTF.y = 130;
         this.noFriendTF.visible = false;
         pane.addChild(this.noFriendTF);
         this.noBlackTF = new Label(Globalization.noBlack,TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.noBlackTF.x = 55;
         this.noBlackTF.y = 130;
         this.noBlackTF.visible = false;
         pane.addChild(this.noBlackTF);
         this.recommendWin = new RecommendWindow();
         var _loc7_:MainData = MainData.getInstance();
         this.updateFriendWindow(_loc7_.userData.uname,_loc7_.groupData.roleModle.htid);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         AppFacade.instance.registerMediator(new FriendMediator(this));
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         this.selectBG.visible = false;
         this.showFriendListUI();
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Point = null;
         var _loc4_:ConfirmInputWindow = null;
         if(this.friendArr.indexOf(param1.target.parent) != -1)
         {
            _loc2_ = this.friendArr.indexOf(param1.target.parent);
            Menu.createMenu(80).addEventListener(ListEvent.selected_Change,this.selectChange_Handler);
            _loc3_ = param1.target.parent.localToGlobal(new Point(param1.localX,param1.localY));
            Menu.show(_loc3_.x,_loc3_.y,this.getMenuData(_loc2_,(param1.target.parent as FriendsItemRender).userID));
            this.friendRender = param1.target.parent;
            this.selectBG.visible = true;
            this.selectBG.x = this.friendRender.x;
            this.selectBG.y = this.friendRender.y + 2;
         }
         else if(this.addFriendBtn == param1.target)
         {
            _loc4_ = PopUpCenter.confirmInputWin(Globalization.tianjiahaoyouinfo,this.inputOKFun,null,1,true);
            _loc4_.textbox.maxChars = 15;
         }
         else if(param1.target == this.recommendBtn)
         {
            if(!ModuleManager.instance.chkModuleIsOpen(RecommendWindow.NAME))
            {
               PopUpCenter.addPopUp(RecommendWindow.NAME,this.recommendWin,true);
            }
         }
      }
      
      private function inputOKFun(param1:String) : void
      {
         if(param1 == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.tianjiahaoyoukong});
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.ADD_FRIEND,param1);
         }
      }
      
      private function getMenuData(param1:int, param2:int) : Array
      {
         var _loc3_:Array = [];
         switch(this.tabBar.selectedIndex)
         {
            case 0:
               _loc3_.push({
                  "label":Globalization.chakan,
                  "itemID":param1,
                  "uid":param2,
                  "type":FriendMenuType.USERINFO
               });
               _loc3_.push({
                  "label":Globalization.siliao,
                  "itemID":param1,
                  "uid":param2,
                  "type":FriendMenuType.PRIVATE
               });
               _loc3_.push({
                  "label":Globalization.shanchuhaoyou,
                  "itemID":param1,
                  "uid":param2,
                  "type":FriendMenuType.DELETE
               });
               _loc3_.push({
                  "label":Globalization.jiaruheimingdan,
                  "itemID":param1,
                  "uid":param2,
                  "type":FriendMenuType.BLACK
               });
               break;
            case 1:
               _loc3_.push({
                  "label":Globalization.chakan,
                  "itemID":param1,
                  "uid":param2,
                  "type":FriendMenuType.USERINFO
               });
               _loc3_.push({
                  "label":Globalization.jiaweihaoyou,
                  "itemID":param1,
                  "uid":param2,
                  "type":FriendMenuType.ADDFRIEND
               });
               _loc3_.push({
                  "label":Globalization.jiechuheimingdan,
                  "itemID":param1,
                  "uid":param2,
                  "type":FriendMenuType.REMOVEBLACK
               });
         }
         return _loc3_;
      }
      
      private function selectChange_Handler(param1:ListEvent) : void
      {
         Menu.hide();
         this.selectBG.visible = false;
         var _loc2_:Object = param1.data;
         switch(_loc2_.type)
         {
            case FriendMenuType.USERINFO:
               AppFacade.instance.sendNotification(NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID,[_loc2_.uid,_loc2_.uname]);
               break;
            case FriendMenuType.PRIVATE:
               AppFacade.instance.sendNotification(NoticeConst.CHAT_PRIVATECHAT,[this.friendRender.userID,this.friendRender.userName]);
               break;
            case FriendMenuType.DELETE:
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.shanchuselect,this.friendRender.nameTF.text),this.deleteOkFun,null,0,true);
               break;
            case FriendMenuType.ADDFRIEND:
               AppFacade.instance.sendNotification(NoticeConst.ADD_FRIEND,this.friendRender.nameTF.text);
               break;
            case FriendMenuType.BLACK:
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.blackSelect,this.friendRender.nameTF.text),this.blackOkFun,null,0,true);
               break;
            case FriendMenuType.REMOVEBLACK:
               AppFacade.instance.sendNotification(NoticeConst.DELETE_FRIEND,this.friendRender.userID);
               break;
            default:
               throw new Error("don\'t found option");
         }
      }
      
      private function deleteOkFun() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.DELETE_FRIEND,this.friendRender.userID);
      }
      
      private function blackOkFun() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK,this.friendRender.userID);
      }
      
      private function onloaderComplete() : void
      {
         if(this.headbitmap != null)
         {
            this.headbitmap.parent.removeChild(this.headbitmap);
         }
         this.headbitmap = Core.dataLib.getImg(this.headUrl);
         this.headbitmap.width = 50;
         this.headbitmap.height = 50;
         this.headbitmap.x = 10;
         this.headbitmap.y = 3;
         pane.addChild(this.headbitmap);
      }
      
      private function onTabBarClick(param1:MouseEvent) : void
      {
         if(this.selectTabIndex == this.tabBar.selectedIndex)
         {
            return;
         }
         this.selectBG.visible = false;
         this.selectTabIndex = this.tabBar.selectedIndex;
         this.pageNavigator.currentPage = 1;
         this.showFriendListUI();
      }
      
      private function isManager(param1:*, param2:int, param3:Array) : Boolean
      {
         return param1.status == 1;
      }
      
      private function showFriendListUI() : void
      {
         var _loc1_:FriendsItemRender = null;
         var _loc3_:int = 0;
         this.noFriendTF.visible = false;
         this.noBlackTF.visible = false;
         this.selectBG.visible = false;
         var _loc2_:Array = [];
         if(this.tabBar.selectedIndex == 0)
         {
            _loc2_ = this.friendList.friendList;
         }
         else if(this.tabBar.selectedIndex == 1)
         {
            _loc2_ = this.friendList.blackList;
         }
         if(Boolean(this.showFriendsCb.isCheck) && this.tabBar.selectedIndex == 0)
         {
            _loc2_ = _loc2_.filter(this.isManager);
         }
         _loc2_ = _loc2_.sortOn(["status","fuid"],Array.NUMERIC);
         this.pageNavigator.totalPage = Math.ceil(_loc2_.length / 10) == 0 ? 1 : uint(Math.ceil(_loc2_.length / 10));
         if(this.pageNavigator.currentPage > this.pageNavigator.totalPage)
         {
            this.pageNavigator.currentPage = this.pageNavigator.totalPage;
         }
         this.pageNavigator.currentPage = this.pageNavigator.currentPage;
         this.pageNavigator.totalPage = this.pageNavigator.totalPage;
         _loc2_ = _loc2_.slice((this.pageNavigator.currentPage - 1) * 10,this.pageNavigator.currentPage * 10);
         while(_loc3_ < 10)
         {
            _loc1_ = this.friendArr[_loc3_];
            if(_loc2_[_loc3_])
            {
               _loc1_.setItemInfo(_loc2_[_loc3_].fuid,_loc2_[_loc3_].funame,_loc2_[_loc3_].status == 1 ? true : false,int(_loc2_[_loc3_].utid),int(_loc2_[_loc3_].level),int(_loc2_[_loc3_].group),int(_loc2_[_loc3_].can_be_order));
               _loc1_.visible = true;
            }
            else
            {
               _loc1_.visible = false;
            }
            _loc3_ += 1;
         }
         if(this.tabBar.selectedIndex == 0 && this.friendList.friendList.length == 0)
         {
            this.noFriendTF.visible = true;
         }
         else if(this.tabBar.selectedIndex == 1 && this.friendList.blackList.length == 0)
         {
            this.noBlackTF.visible = true;
         }
      }
      
      private function onCheckHandler(param1:Event) : void
      {
         if(param1.target == this.showFriendsCb)
         {
            this.showFriendListUI();
         }
      }
      
      public function updateFriendWindow(param1:String, param2:int) : void
      {
         this.nameTF.setText(param1);
         this.headUrl = UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(param2));
         Core.dataLib.load([this.headUrl],this.onloaderComplete);
      }
      
      public function updateFriendList(param1:Array, param2:Array) : void
      {
         this.friendList.friendList = param1;
         this.friendList.blackList = param2;
         this.showFriendListUI();
      }
      
      public function setRecommend(param1:Object) : void
      {
         var _loc2_:Array = param1 as Array;
         this.recommendWin.setDate(_loc2_[0],_loc2_[1]);
      }
      
      public function resetRecommend() : void
      {
         this.recommendWin.resetRecommend();
      }
   }
}

