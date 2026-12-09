package game.modules.activity.view.mc.guildBattle
{
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.activity.dataVo.GuildMemberDataVo;
   import game.modules.activity.utils.ActivityUtils;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.PageNavigator;
   
   public class PlayerListUI extends UISprite
   {
      
      private var _playerListUIArr:Array = [];
      
      private var _playerDataArr:Array;
      
      public var pageBtn:PageNavigator;
      
      public var endPlayerFun:Function;
      
      public function PlayerListUI(param1:int = 0)
      {
         var _loc7_:PlayerListItem = null;
         var _loc8_:UISkin = null;
         super();
         var _loc2_:UISkin = UIManager.getUISkin("intro_small_bg");
         var _loc3_:int = param1 == 0 ? 480 : 487;
         _loc2_.setSize(_loc3_,318);
         this.addChild(_loc2_);
         var _loc4_:Boolean = param1 == 0 ? false : true;
         var _loc5_:PlayerListItem = new PlayerListItem(true,_loc4_);
         this.addChild(_loc5_);
         var _loc6_:int = 0;
         while(_loc6_ < ActivityUtils.LIST_NUM)
         {
            _loc7_ = param1 == 0 ? new PlayerListItem(false,false) : new PlayerAdjustItem();
            _loc7_.y = 29 + _loc6_ * 25;
            this._playerListUIArr.push(_loc7_);
            this.addChild(_loc7_);
            if(_loc7_ is PlayerAdjustItem)
            {
               (_loc7_ as PlayerAdjustItem).endPlayerBtn.addEventListener(MouseEvent.CLICK,this.onClickEndPlay);
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < 5)
         {
            _loc8_ = UIManager.getUISkin("split_small_ver");
            _loc8_.x = _loc5_.getSpaceByIndex(_loc6_);
            _loc8_.y = 30;
            _loc8_.height = 251;
            this.addChild(_loc8_);
            _loc6_++;
         }
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = _loc3_ - this.pageBtn.width >> 1;
         this.pageBtn.y = 287;
         this.addChild(this.pageBtn);
         this.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
      }
      
      private function onClickEndPlay(param1:MouseEvent) : void
      {
         var _loc2_:PlayerListItem = param1.target.parent as PlayerListItem;
         this.endPlayerFun && this.endPlayerFun(_loc2_.uid);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateListData(this._playerDataArr);
      }
      
      public function updateListData(param1:Array) : void
      {
         var _loc5_:PlayerListItem = null;
         var _loc6_:GuildMemberDataVo = null;
         var _loc7_:Boolean = false;
         this._playerDataArr = param1;
         var _loc2_:int = int(this.pageBtn.currentPage);
         var _loc3_:int = (_loc2_ - 1) * ActivityUtils.LIST_NUM;
         var _loc4_:int = _loc2_ * ActivityUtils.LIST_NUM;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = this._playerListUIArr[_loc3_ % ActivityUtils.LIST_NUM];
            _loc6_ = this._playerDataArr[_loc3_];
            if(_loc6_)
            {
               _loc6_.order = _loc3_ + 1;
               _loc7_ = this._playerDataArr.length - _loc6_.order >= 15 ? true : false;
               _loc5_.setData(_loc6_,_loc7_);
            }
            else
            {
               _loc5_.clearData();
            }
            _loc3_++;
         }
      }
   }
}

