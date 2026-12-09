package botTeam.ui
{
   import botTeam.mediators.TeamBotFriendMediator;
   import flash.display.*;
   import flash.events.*;
   import flash.geom.*;
   import flash.text.*;
   import game.data.user.*;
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
   import util.Globalization;
   
   public class TeamBotFriendWindow extends PopUpWindow
   {
      
      public static const NAME:String = "TeamBotFriendWindow";
      
      public var saveConfig:Button;
      
      public var tabBar:TabPane;
      
      private var renderY:int = 28;
      
      private var renderHeight:int = 28;
      
      private var friendArr:Array;
      
      private var friendRender:FriendsItemRender;
      
      private var selectTabIndex:int = 0;
      
      public var pageNavigator:PageNavigator;
      
      private var noFriendTF:Label;
      
      private var noVassalTF:Label;
      
      private var _list:Array;
      
      private var _selectList:Array;
      
      public function TeamBotFriendWindow()
      {
         var _loc1_:FriendsItemRender = null;
         var _loc4_:int = 0;
         super(200,480);
         this.isLive = false;
         this.allowDrag = true;
         this.setTitleImageData(UIManager.getUISkin("title_friend").bitmapData);
         this.friendArr = [];
         this.saveConfig = new Button(Globalization.getString("copy.82"),null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.saveConfig.x = 60;
         this.saveConfig.y = 415;
         this.saveConfig.setTextOffset(0,-2);
         pane.addChild(this.saveConfig);
         var _loc2_:UISkin = UIManager.getUISkin("tab_bg");
         _loc2_.x = -2;
         _loc2_.y = 5;
         _loc2_.width = 160;
         pane.addChild(_loc2_);
         this.tabBar = new TabPane([Globalization.getString("sail.2"),Globalization.getString("friend.1")],0,70);
         this.tabBar.x = 5;
         this.tabBar.y = 22;
         pane.addChild(this.tabBar);
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         _loc3_.x = 2;
         _loc3_.y = 28;
         _loc3_.width = 185;
         _loc3_.height = 380;
         pane.addChild(_loc3_);
         while(_loc4_ < 10)
         {
            _loc1_ = new FriendsItemRender();
            _loc1_.x = 8;
            _loc1_.y = this.renderY + _loc4_ * this.renderHeight;
            pane.addChild(_loc1_);
            _loc1_.visible = false;
            this.friendArr[this.friendArr.length] = _loc1_;
            _loc4_ += 1;
         }
         this.pageNavigator = new PageNavigator();
         this.pageNavigator.x = 50;
         this.pageNavigator.y = 382;
         pane.addChild(this.pageNavigator);
         this.noFriendTF = new Label(Globalization.noFriend,TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.noFriendTF.x = 55;
         this.noFriendTF.y = 130;
         this.noFriendTF.visible = false;
         pane.addChild(this.noFriendTF);
         this.noVassalTF = new Label(Globalization.getString("copy.83"),TextFormatLib.format_0xFFFFFF_14px,[FilterLib.glow_0x272727]);
         this.noVassalTF.x = 55;
         this.noVassalTF.y = 130;
         this.noVassalTF.visible = false;
         pane.addChild(this.noVassalTF);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         AppFacade.instance.registerMediator(new TeamBotFriendMediator(this));
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Point = null;
         if(this.friendArr.indexOf(param1.target.parent) != -1)
         {
            _loc2_ = this.friendArr.indexOf(param1.target.parent);
            _loc3_ = param1.target.parent.localToGlobal(new Point(param1.localX,param1.localY));
            this.friendRender = param1.target.parent;
         }
         else if(this.saveConfig == param1.target)
         {
         }
      }
      
      private function getMenuData(param1:int, param2:int) : Array
      {
         var _loc3_:Array = [];
         switch(this.tabBar.selectedIndex)
         {
            case 0:
            case 1:
         }
         return _loc3_;
      }
      
      private function showFriendListUI(param1:int = 1, param2:int = 1) : void
      {
         var _loc3_:FriendsItemRender = null;
         var _loc5_:int = 0;
         this.noFriendTF.visible = false;
         this.noVassalTF.visible = false;
         var _loc4_:Array = this._list;
         this.pageNavigator.totalPage = param2;
         this.pageNavigator.currentPage = param1;
         while(_loc5_ < 10)
         {
            _loc3_ = this.friendArr[_loc5_];
            if(_loc4_[_loc5_])
            {
               _loc3_.setItemInfo(_loc4_[_loc5_].uid,_loc4_[_loc5_].uname,_loc4_[_loc5_].utid,_loc4_[_loc5_].level,this._selectList.indexOf(_loc4_[_loc5_].uid) != -1);
               _loc3_.visible = true;
            }
            else
            {
               _loc3_.visible = false;
            }
            _loc5_ += 1;
         }
         if(this.tabBar.selectedIndex == 0 && this._list.length == 0)
         {
            this.noVassalTF.visible = true;
         }
         else if(this.tabBar.selectedIndex == 1 && this._list.length == 0)
         {
            this.noFriendTF.visible = true;
         }
      }
      
      public function updateFriendList(param1:Array, param2:Array, param3:int, param4:int) : void
      {
         this._list = param1;
         this._selectList = param2;
         this.showFriendListUI(param3,param4);
      }
      
      public function forzen() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < 10)
         {
            this.friendRender = this.friendArr[_loc1_];
            if(this.friendRender.visible)
            {
               if(this.friendRender.isChecked)
               {
                  this.friendRender.enabled = true;
               }
               else
               {
                  this.friendRender.enabled = false;
               }
            }
            _loc1_ += 1;
         }
      }
      
      public function unForzen() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < 10)
         {
            this.friendRender = this.friendArr[_loc1_];
            if(this.friendRender.visible)
            {
               this.friendRender.enabled = true;
            }
            _loc1_ += 1;
         }
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(TeamBotFriendMediator.NAME);
         super.dispose();
      }
   }
}

