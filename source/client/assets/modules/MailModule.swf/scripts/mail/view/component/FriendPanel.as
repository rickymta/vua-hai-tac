package mail.view.component
{
   import flash.display.*;
   import flash.events.*;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.events.PageNavigatorEvent;
   import game.manager.*;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.*;
   import mmo.ui.control.label.*;
   import mmo.ui.control.list.List;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.tab.*;
   import mmo.ui.event.ListEvent;
   import util.Globalization;
   
   public class FriendPanel extends Sprite
   {
      
      public var closebtn:ImgButton;
      
      public var tabBar:TabPane;
      
      public var pageNavigator:PageNavigator;
      
      public var selectText:String;
      
      public var row:int = 8;
      
      private var list:List;
      
      public var unionList:Array;
      
      private var unionCount:int;
      
      public var friendList:Array;
      
      private var friendCount:int;
      
      private var max:int = 1;
      
      private var selectIndex:int = 0;
      
      public function FriendPanel()
      {
         var _loc4_:UISkin = null;
         super();
         this.visible = false;
         var _loc1_:UISkin = UIManager.getUISkin("info_bg");
         _loc1_.width = 160;
         _loc1_.height = 260;
         this.addChild(_loc1_);
         var _loc2_:int = 30;
         var _loc3_:int = 0;
         while(_loc3_ < 8)
         {
            _loc4_ = UIManager.getUISkin("text_bg");
            _loc4_.y = _loc3_ * 25 + _loc2_;
            _loc4_.x = 0;
            _loc4_.width = 140;
            _loc4_.height = 23;
            this.addChild(_loc4_);
            _loc3_ += 1;
         }
         this.closebtn = new ImgButton(UIManager.getMultiUISkin("btn_close"));
         this.closebtn.x = 140;
         this.closebtn.y = 6;
         this.addChild(this.closebtn);
         this.tabBar = new TabPane([Globalization.haoyou,Globalization.gonghui],0,55,100,100,UIManager.getMultiUISkin("button2"),1);
         this.tabBar.Gap = 5;
         this.tabBar.x = 10;
         this.tabBar.y = 32;
         this.addChild(this.tabBar);
         this.list = new List(149,20,new ClassFactory(FriendItem),5);
         this.list.addEventListener(ListEvent.clickItem,this.clickItem);
         this.list.x = 6;
         this.list.y = 30;
         this.list.canSelected = false;
         this.list.setfoucedImg(UIManager.getUISkin("select_mask"));
         addChild(this.list);
         this.pageNavigator = new PageNavigator();
         this.pageNavigator.x = 30;
         this.pageNavigator.y = 235;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         this.addChild(this.pageNavigator);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.setFriends();
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         if(this.tabBar.selectedIndex == 0)
         {
            this.setData(this.friendList.slice((this.pageNavigator.currentPage - 1) * this.row,this.pageNavigator.currentPage * this.row));
         }
         else if(this.tabBar.selectedIndex == 1)
         {
            if(MainData.getInstance().userData.guild_id > 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.GET_UNION_MEMBERLIST,[(this.pageNavigator.currentPage - 1) * this.row,this.row + 1]);
            }
            else
            {
               this.setUnionMember([],0);
            }
         }
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step22))
            {
               this.tabBar.setTabVisible(1,true);
            }
            else
            {
               this.tabBar.setTabVisible(1,false);
            }
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step8))
            {
               this.tabBar.setTabVisible(0,true);
            }
            else
            {
               this.tabBar.setTabVisible(0,false);
            }
         }
      }
      
      private function clickItem(param1:ListEvent) : void
      {
         this.selectText = param1.data[1].toString();
         this.dispatchEvent(new Event(Event.CHANGE));
      }
      
      private function setData(param1:Array) : void
      {
         this.list.bind(param1,new ClassFactory(FriendItem));
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(param1.target.parent == this.tabBar)
         {
            if(this.selectIndex == this.tabBar.selectedIndex)
            {
               return;
            }
            this.selectIndex = this.tabBar.selectedIndex;
            if(this.tabBar.selectedIndex == 0)
            {
               this.pageNavigator.currentPage = 1;
               this.friendCount = this.friendList.length;
               this.max = Math.ceil(this.friendCount / this.row);
               if(this.max == 0)
               {
                  this.max = 1;
               }
               this.pageNavigator.totalPage = this.max;
               if(this.friendList != null)
               {
                  this.setData(this.friendList.slice((this.pageNavigator.currentPage - 1) * this.row,this.pageNavigator.currentPage * this.row));
               }
               else
               {
                  this.setData([]);
               }
            }
            else if(this.tabBar.selectedIndex == 1)
            {
               this.pageNavigator.currentPage = 1;
               this.max = Math.ceil(this.unionCount / this.row);
               if(this.max == 0)
               {
                  this.max = 1;
               }
               this.pageNavigator.totalPage = this.max;
               if(this.unionList == null)
               {
                  this.setData([]);
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.GET_UNION_MEMBERLIST,[(this.pageNavigator.currentPage - 1) * this.row,this.row + 1]);
            }
         }
      }
      
      public function setUnionMember(param1:Array, param2:int) : void
      {
         this.unionList = param1;
         this.unionCount = param2;
         this.max = Math.ceil(param2 / this.row);
         if(this.tabBar.selectedIndex == 1)
         {
            this.setData(this.unionList);
            this.pageNavigator.totalPage = this.max;
         }
      }
      
      public function setFriends() : void
      {
         this.friendList = [];
         var _loc1_:int = int(MainData.getInstance().friendData.friendList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.friendList.push([MainData.getInstance().friendData.friendList[_loc2_].level,MainData.getInstance().friendData.friendList[_loc2_].funame]);
            _loc2_ += 1;
         }
         this.friendCount = _loc1_;
         this.max = Math.ceil(this.friendCount / this.row);
         if(this.tabBar.selectedIndex == 0)
         {
            this.setData(this.friendList.slice((this.pageNavigator.currentPage - 1) * this.row,this.pageNavigator.currentPage * this.row));
            this.pageNavigator.totalPage = this.max;
         }
      }
   }
}

