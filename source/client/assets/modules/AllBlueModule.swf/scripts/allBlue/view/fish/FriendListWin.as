package allBlue.view.fish
{
   import allBlue.event.FishOrderEvent;
   import allBlue.mediator.FriendWinMediator;
   import allBlue.view.component.FriendListItem;
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FriendListWin extends UISprite
   {
      
      public static const LIST_MAX_NUM:int = 6;
      
      private var _flexRightBtn:ImgButton;
      
      private var _flexLeftBtn:ImgButton;
      
      private var _listContainer:Sprite;
      
      private var _myIcon:Icon;
      
      private var _myName:Label;
      
      public var listTab:TabPane;
      
      public var pageBtn:PageNavigatorEnhance;
      
      private var _tipsSubordinate:Label;
      
      private var _gotoPortBtn:Button;
      
      private var _listArr:Array = [];
      
      private var _selListItem:FriendListItem;
      
      private var _isFelxOpen:Boolean;
      
      public function FriendListWin()
      {
         var _loc8_:FriendListItem = null;
         super();
         this._flexRightBtn = new ImgButton(UIManager.getMultiUISkin("friendFishBtnRight"));
         this._flexRightBtn.y = 189;
         this.addChild(this._flexRightBtn);
         this._flexRightBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this._flexRightBtn.visible = false;
         this._flexLeftBtn = new ImgButton(UIManager.getMultiUISkin("friendFishBtnLeft"));
         this._flexLeftBtn.y = 189;
         this.addChild(this._flexLeftBtn);
         this._flexLeftBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this._isFelxOpen = false;
         this._listContainer = new Sprite();
         this._listContainer.x = 16;
         this.addChild(this._listContainer);
         var _loc1_:UISkin = UIManager.getUISkin("win_guide");
         _loc1_.setSize(196,492);
         this._listContainer.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("allBlueFish.66"),TextFormatLib.format_0xffb932_14px_verdana);
         _loc2_.x = 65;
         this._listContainer.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("tab_bg");
         _loc3_.width = 187;
         _loc3_.x = 5;
         _loc3_.y = 95;
         this._listContainer.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("black_bg");
         _loc4_.setSize(50,50);
         _loc4_.x = 17;
         _loc4_.y = 34;
         this._listContainer.addChild(_loc4_);
         this._myIcon = new Icon();
         this._myIcon.x = 17;
         this._myIcon.y = 34;
         this._listContainer.addChild(this._myIcon);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.x = 67;
         _loc5_.y = 36;
         _loc5_.setSize(124,24);
         this._listContainer.addChild(_loc5_);
         this._myName = new Label("",TextFormatLib.format_0xffb932_12px);
         this._myName.x = 75;
         this._myName.y = 38;
         this._listContainer.addChild(this._myName);
         this.listTab = new TabPane([Globalization.getString("friend.4"),Globalization.getString("sail.30")],0,80);
         this.listTab.x = 8;
         this.listTab.y = 112;
         this._listContainer.addChild(this.listTab);
         this.listTab.addEventListener(TabEvent.Tab_IndexChange,this.onTabChange);
         var _loc6_:UISkin = UIManager.getUISkin("group_bg");
         _loc6_.x = 7;
         _loc6_.y = 116;
         _loc6_.setSize(180,340);
         this._listContainer.addChild(_loc6_);
         var _loc7_:int = 0;
         while(_loc7_ < LIST_MAX_NUM)
         {
            _loc8_ = new FriendListItem();
            _loc8_.x = 15;
            _loc8_.y = 125 + _loc7_ * 54;
            this._listArr.push(_loc8_);
            _loc7_++;
         }
         this._tipsSubordinate = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this._tipsSubordinate.x = 16;
         this._tipsSubordinate.y = 394;
         this._tipsSubordinate.width = 164;
         this._tipsSubordinate.htmlText = Globalization.getString("allBlueFish.86");
         this._tipsSubordinate.wordWrap = true;
         this._listContainer.addChild(this._tipsSubordinate);
         this._tipsSubordinate.visible = false;
         this.pageBtn = new PageNavigatorEnhance();
         this.pageBtn.x = 47;
         this.pageBtn.y = 462;
         this._listContainer.addChild(this.pageBtn);
         this.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this._gotoPortBtn = new Button(Globalization.getString("allBlueFish.88"),null,80,UIManager.getMultiUISkin("button_big"));
         this._gotoPortBtn.x = 196 - this._gotoPortBtn.width >> 1;
         this._gotoPortBtn.y = 459;
         this._listContainer.addChild(this._gotoPortBtn);
         this._gotoPortBtn.visible = false;
         this._gotoPortBtn.addEventListener(MouseEvent.CLICK,this.onGotoPort);
         this.setMyIcon();
         AppFacade.instance.registerMediator(new FriendWinMediator(this));
      }
      
      private function onGotoPort(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GET_PORT_ALLBLUE);
      }
      
      private function onTabChange(param1:Event) : void
      {
         this.setSelectedItem(null);
         if(this.listTab.selectedIndex == 0)
         {
            this._tipsSubordinate.visible = false;
            this.pageBtn.visible = true;
            this._gotoPortBtn.visible = false;
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_FRIEND_LIST,{
               "curPage":this.pageBtn.currentPage,
               "num":LIST_MAX_NUM
            });
         }
         else
         {
            this._tipsSubordinate.visible = true;
            this.pageBtn.visible = false;
            this._gotoPortBtn.visible = true;
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_SUBORDINATE_LIST);
         }
      }
      
      private function onClickFlexBtn(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         switch(_loc2_)
         {
            case this._flexRightBtn:
               TweenLite.to(this,0.2,{"x":Core.stgW - 16});
               this._flexRightBtn.visible = false;
               this._flexLeftBtn.visible = true;
               this._isFelxOpen = false;
               break;
            case this._flexLeftBtn:
               TweenLite.to(this,0.2,{"x":Core.stgW - 210});
               this._flexLeftBtn.visible = false;
               this._flexRightBtn.visible = true;
               this._isFelxOpen = true;
               if(this.listTab.selectedIndex == 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_GET_FRIEND_LIST,{
                     "curPage":this.pageBtn.currentPage,
                     "num":LIST_MAX_NUM
                  });
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_GET_SUBORDINATE_LIST);
               }
         }
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setSelectedItem(null);
         AppFacade.instance.sendNotification(NoticeConst.CS_GET_FRIEND_LIST,{
            "curPage":this.pageBtn.currentPage,
            "num":LIST_MAX_NUM
         });
      }
      
      private function setSelectedItem(param1:FriendListItem) : void
      {
         if(this._selListItem)
         {
            this._selListItem.isSelect = false;
         }
         if(param1 == null)
         {
            return;
         }
         this._selListItem = param1;
         this._selListItem.isSelect = true;
      }
      
      private function setMyIcon() : void
      {
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         var _loc2_:int = int(_loc1_.htid);
         var _loc3_:String = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc2_);
         this._myIcon.setData("bitmaps/heroHeads/" + _loc3_);
         var _loc4_:int = int(_loc1_.level);
         var _loc5_:String = _loc1_.name;
         this._myName.text = StringUtil.substitute("Lv.{0} {1}",_loc4_,_loc5_);
      }
      
      private function onClickListItem(param1:MouseEvent) : void
      {
         var listItem:FriendListItem = null;
         var event:MouseEvent = param1;
         listItem = event.currentTarget as FriendListItem;
         if(event.target == listItem.conquerBtn)
         {
            if(listItem.isConquest)
            {
               PopUpCenter.confirmWin(Globalization.getString("Gl.89"),function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_VASSAL_CONQUER,listItem.friendId);
                  AppFacade.instance.sendNotification(NoticeConst.CS_GET_FRIEND_LIST,{
                     "curPage":pageBtn.currentPage,
                     "num":LIST_MAX_NUM
                  });
               },null,0,true);
            }
            else
            {
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("sail.15"),listItem.friendName),function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.CS_GIVEUP_VASSAL_ALLBLUE,listItem.friendId);
                  if(listTab.selectedIndex == 0)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_GET_FRIEND_LIST,{
                        "curPage":pageBtn.currentPage,
                        "num":LIST_MAX_NUM
                     });
                  }
                  else if(listTab.selectedIndex == 1)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.CS_GET_SUBORDINATE_LIST);
                  }
               },null,0,true);
            }
            return;
         }
         this.setSelectedItem(listItem);
         this.dispatchEvent(new FishOrderEvent(FishOrderEvent.ENTER_FRIEND_HOME,listItem.friendId));
      }
      
      public function setFriendList(param1:int, param2:Array) : void
      {
         var _loc3_:FriendListItem = null;
         var _loc4_:Object = null;
         var _loc6_:String = null;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc9_:int = 0;
         this.pageBtn.totalPage = param1;
         if(param2 == null)
         {
            return;
         }
         var _loc5_:int = 0;
         while(_loc5_ < LIST_MAX_NUM)
         {
            _loc3_ = this._listArr[_loc5_];
            _loc4_ = param2[_loc5_];
            if(_loc4_ == null)
            {
               _loc3_.parent && _loc3_.parent.removeChild(_loc3_);
               _loc3_.removeEventListener(MouseEvent.CLICK,this.onClickListItem);
            }
            else
            {
               _loc3_.friendId = _loc4_.uid;
               _loc6_ = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc4_.htid);
               _loc7_ = _loc4_.isthief == 0 ? false : true;
               _loc8_ = _loc4_.iswish == 0 ? false : true;
               _loc9_ = int(_loc4_.isconquer);
               _loc3_.setFriendData(_loc6_,_loc4_.level,_loc4_.uname,_loc7_,_loc8_,_loc9_);
               this._listContainer.addChild(_loc3_);
               _loc3_.addEventListener(MouseEvent.CLICK,this.onClickListItem);
            }
            _loc5_++;
         }
      }
      
      public function updateFriendWin() : void
      {
         if(this.listTab.selectedIndex == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_FRIEND_LIST,{
               "curPage":this.pageBtn.currentPage,
               "num":LIST_MAX_NUM
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_SUBORDINATE_LIST);
         }
      }
      
      public function resize() : void
      {
         if(this._isFelxOpen)
         {
            this.x = Core.stgW - 210;
         }
         else
         {
            this.x = Core.stgW - 16;
         }
         this.y = Core.stgH - 472 >> 1;
      }
   }
}

