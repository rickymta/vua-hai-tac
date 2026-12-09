package game.modules.activity.view.mc.guildBattle
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.activity.dataVo.GuildMemberDataVo;
   import game.modules.activity.utils.ActivityUtils;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.page.PageNavigator;
   
   public class MemberListUI extends Sprite
   {
      
      private var _memeberListUIArr:Array = [];
      
      public var pageBtn:PageNavigator;
      
      public var startPlayerFun:Function;
      
      public function MemberListUI()
      {
         var _loc4_:MemberListItem = null;
         var _loc5_:UISkin = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("intro_small_bg");
         _loc1_.setSize(240,318);
         this.addChild(_loc1_);
         var _loc2_:MemberListItem = new MemberListItem(false);
         this.addChild(_loc2_);
         var _loc3_:int = 0;
         while(_loc3_ < ActivityUtils.LIST_NUM)
         {
            _loc4_ = new MemberListItem();
            _loc4_.y = 29 + _loc3_ * 25;
            this._memeberListUIArr.push(_loc4_);
            this.addChild(_loc4_);
            _loc4_.startPlayerBtn.addEventListener(MouseEvent.CLICK,this.onClickStartBtn);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc5_ = UIManager.getUISkin("split_small_ver");
            _loc5_.x = _loc2_.getSpaceByIndex(_loc3_);
            _loc5_.y = 30;
            _loc5_.height = 251;
            this.addChild(_loc5_);
            _loc3_++;
         }
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 240 - this.pageBtn.width >> 1;
         this.pageBtn.y = 287;
         this.addChild(this.pageBtn);
         this.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
      }
      
      private function onClickStartBtn(param1:MouseEvent) : void
      {
         var _loc2_:MemberListItem = param1.target.parent as MemberListItem;
         this.startPlayerFun && this.startPlayerFun(_loc2_.uid);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CS_GUILDCHALLENGE_ALL,this.pageBtn.currentPage);
      }
      
      public function updateListData(param1:Array) : void
      {
         var _loc3_:MemberListItem = null;
         var _loc4_:GuildMemberDataVo = null;
         var _loc2_:int = 0;
         while(_loc2_ < ActivityUtils.LIST_NUM)
         {
            _loc3_ = this._memeberListUIArr[_loc2_ % ActivityUtils.LIST_NUM];
            _loc4_ = param1[_loc2_];
            if(_loc4_)
            {
               _loc4_.order = _loc2_ + 1;
               _loc3_.setData(_loc4_);
            }
            else
            {
               _loc3_.clearData();
            }
            _loc2_++;
         }
      }
      
      public function updateMemberStatusByUid(param1:int, param2:Boolean) : void
      {
         var _loc3_:MemberListItem = null;
         for each(_loc3_ in this._memeberListUIArr)
         {
            if(_loc3_.uid == param1)
            {
               _loc3_.updateStatus(param2);
               return;
            }
         }
      }
   }
}

