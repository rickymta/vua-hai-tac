package redpaper.view
{
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   import game.data.group.HeroDataUtil;
   import game.data.user.*;
   import game.events.PageNavigatorEvent;
   import game.manager.*;
   import game.mvc.*;
   import mmo.*;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.*;
   import mmo.ui.control.button.*;
   import mmo.ui.control.label.*;
   import mmo.ui.control.menu.*;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.tab.*;
   import mmo.ui.control.window.*;
   import mmo.ui.event.*;
   import redpaper.friend.PaperFriendList;
   import redpaper.friend.PaperFriendsItemRender;
   import redpaper.mediator.PaperFriendMediator;
   import util.Globalization;
   
   public class RedPaperFriendWin extends PopUpWindow
   {
      
      public static const NAME:String = "RedPaperFriendWin";
      
      public var nameTF:Label;
      
      public var recommendBtn:Button;
      
      public var addFriendBtn:Button;
      
      public var tabBar:TabPane;
      
      private var renderY:int = 98;
      
      private var renderHeight:int = 28;
      
      private var friendArr:Array;
      
      private var friendList:PaperFriendList;
      
      private var maxFriend:int = 200;
      
      private var friendRender:PaperFriendsItemRender;
      
      private var selectTabIndex:int = 0;
      
      private var headUrl:String;
      
      private var pageNavigator:PageNavigator;
      
      public var selectBG:UISkin;
      
      private var headbitmap:Bitmap;
      
      private var noFriendTF:Label;
      
      private var curY:int = 65;
      
      public function RedPaperFriendWin()
      {
         var _loc1_:PaperFriendsItemRender = null;
         var _loc4_:int = 0;
         super(200,480 - 70);
         this.friendArr = [];
         this.friendList = new PaperFriendList();
         this.nameTF = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.nameTF.width = 110;
         this.nameTF.x = 72;
         this.nameTF.y = 8;
         pane.addChild(this.nameTF);
         var _loc2_:UISkin = UIManager.getUISkin("tab_bg");
         _loc2_.x = -2;
         _loc2_.y = 68 - this.curY;
         _loc2_.width = 160;
         pane.addChild(_loc2_);
         this.tabBar = new TabPane([Globalization.wodehaoyou],0,70);
         this.tabBar.y = this.tabBar.height;
         this.tabBar.x = 5;
         this.tabBar.y = 85 - this.curY;
         this.tabBar.addEventListener(MouseEvent.CLICK,this.onTabBarClick);
         pane.addChild(this.tabBar);
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         _loc3_.x = 2;
         _loc3_.y = 90 - this.curY;
         _loc3_.width = 185;
         _loc3_.height = 320;
         pane.addChild(_loc3_);
         this.selectBG = UIManager.getUISkin("select_mask");
         this.selectBG.width = 174;
         this.selectBG.height = 28;
         this.selectBG.visible = false;
         pane.addChild(this.selectBG);
         while(_loc4_ < 10)
         {
            _loc1_ = new PaperFriendsItemRender();
            _loc1_.x = 8;
            _loc1_.y = this.renderY + _loc4_ * this.renderHeight - this.curY;
            pane.addChild(_loc1_);
            _loc1_.visible = false;
            this.friendArr[this.friendArr.length] = _loc1_;
            _loc4_ += 1;
         }
         this.pageNavigator = new PageNavigator();
         this.pageNavigator.x = 50;
         this.pageNavigator.y = 382 - this.curY;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         pane.addChild(this.pageNavigator);
         this.noFriendTF = new Label(Globalization.getString("redPaper.4"),TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.noFriendTF.x = 55;
         this.noFriendTF.y = 130 - this.curY;
         this.noFriendTF.visible = false;
         pane.addChild(this.noFriendTF);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         AppFacade.instance.registerMediator(new PaperFriendMediator(this));
      }
      
      private function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         this.selectBG.visible = false;
         this.showFriendListUI();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.updatePoint();
      }
      
      public function updatePoint() : void
      {
         this.x = Core.stgW / 2 + 193;
         this.y = (Core.stg.stageHeight - this.height) / 2 - 55;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Point = null;
         if(this.friendArr.indexOf(param1.target.parent) != -1)
         {
            _loc2_ = this.friendArr.indexOf(param1.target.parent);
            Menu.createMenu(80).addEventListener(ListEvent.selected_Change,this.selectChange_Handler);
            _loc3_ = param1.target.parent.localToGlobal(new Point(param1.localX,param1.localY));
            this.friendRender = param1.target.parent;
            this.selectBG.visible = true;
            this.selectBG.x = this.friendRender.x;
            this.selectBG.y = this.friendRender.y + 2;
         }
      }
      
      private function selectChange_Handler(param1:ListEvent) : void
      {
         Menu.hide();
         this.selectBG.visible = false;
         var _loc2_:Object = param1.data;
         var _loc3_:* = _loc2_.type;
         switch(0)
         {
         }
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
         var _loc1_:PaperFriendsItemRender = null;
         var _loc3_:int = 0;
         this.noFriendTF.visible = false;
         this.selectBG.visible = false;
         var _loc2_:Array = [];
         if(this.tabBar.selectedIndex == 0)
         {
            _loc2_ = this.friendList.friendList;
         }
         _loc2_ = _loc2_.filter(this.isManager);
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
               _loc1_.setItemInfo(_loc2_[_loc3_].fuid,_loc2_[_loc3_].funame,_loc2_[_loc3_].status == 1 ? true : false,int(_loc2_[_loc3_].utid),int(_loc2_[_loc3_].level),int(_loc2_[_loc3_].group));
               _loc1_.visible = true;
            }
            else
            {
               _loc1_.visible = false;
            }
            _loc3_ += 1;
         }
         if(_loc2_.length == 0)
         {
            this.noFriendTF.visible = true;
         }
      }
      
      public function updateFriendWindow(param1:String, param2:int) : void
      {
         this.nameTF.setText(param1);
         this.headUrl = UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(param2));
         Core.dataLib.load([this.headUrl],this.onloaderComplete);
      }
      
      public function updateFriendList(param1:Array) : void
      {
         this.friendList.friendList = param1;
         this.showFriendListUI();
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PaperFriendMediator.NAME);
      }
   }
}

