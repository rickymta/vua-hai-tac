package application.view.battleInfo.formation
{
   import flash.display.Bitmap;
   import mmo.ui.control.UISprite;
   import model.PlayerListModel;
   import model.PlayerModel;
   import mx.binding.utils.BindingUtils;
   import mx.binding.utils.ChangeWatcher;
   import sourceManager.SourceManager;
   
   public class BattleFormationGrid extends UISprite
   {
      
      private var _gid:uint;
      
      private var _bitmap:Bitmap;
      
      private var _state_bg:uint = 999;
      
      private var _state_circle:uint = 999;
      
      private var _watcher:ChangeWatcher;
      
      private var _uid:uint;
      
      private const COLOR_BG_NULL:uint = 13421772;
      
      private const COLOR_BG_ACTIVE:uint = 26367;
      
      private const COLOR_BG_DEAD:uint = 6710886;
      
      private const STATE_BG_NULL:uint = 0;
      
      private const STATE_BG_ACTIVE:uint = 1;
      
      private const STATE_BG_DEAD:uint = 2;
      
      private const COLOR_CIRCLE_HEALTH:uint = 52275;
      
      private const COLOR_CIRCLE_WEAK:uint = 13382400;
      
      private const STATE_CIRCLE_HEALTH:uint = 0;
      
      private const STATE_CIRCLE_WEAK:uint = 1;
      
      private const STATE_CIRCLE_HURT:uint = 3;
      
      private const STATE_CIRCLE_DEAD:uint = 2;
      
      private const LENGTH:uint = 20;
      
      public function BattleFormationGrid(param1:uint, param2:uint = 0)
      {
         super();
         this._gid = param1;
         this._uid = param2;
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this._state_bg = this.STATE_BG_NULL;
         this._bitmap = new Bitmap();
         this.addChild(this._bitmap);
         param2 && this.bind();
      }
      
      public function backGroundToNullState() : void
      {
         if(this._state_bg != this.STATE_BG_NULL)
         {
            this._state_bg = this.STATE_BG_NULL;
         }
      }
      
      public function backGroundToActiveState() : void
      {
         if(this._state_bg != this.STATE_BG_ACTIVE)
         {
            this._state_bg = this.STATE_BG_ACTIVE;
         }
      }
      
      public function backGroundToDeadState() : void
      {
         if(this._state_bg != this.STATE_BG_DEAD)
         {
            this._state_bg = this.STATE_BG_DEAD;
         }
      }
      
      public function circleToHealthState() : void
      {
         if(this._state_circle != this.STATE_CIRCLE_HEALTH)
         {
            this._state_circle = this.STATE_CIRCLE_HEALTH;
            this.drawCircle();
         }
      }
      
      public function circleToWeakState() : void
      {
         if(this._state_circle != this.STATE_CIRCLE_WEAK)
         {
            this._state_circle = this.STATE_CIRCLE_WEAK;
            this.drawCircle();
         }
      }
      
      public function circleToHurtState() : void
      {
         if(this._state_circle != this.STATE_CIRCLE_HURT)
         {
            this._state_circle = this.STATE_CIRCLE_HURT;
            this.drawCircle();
         }
      }
      
      public function circleToDeadState() : void
      {
         if(this._state_circle != this.STATE_CIRCLE_DEAD)
         {
            this._state_circle = this.STATE_CIRCLE_DEAD;
            this.drawCircle();
            this.backGroundToDeadState();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.releaseBind();
      }
      
      private function bind() : void
      {
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this.uid);
         if(_loc1_)
         {
            if(this._watcher)
            {
               this.releaseBind();
            }
            this._watcher = BindingUtils.bindSetter(this.onDataChage,_loc1_,"currentHP");
            _loc1_.addEventListener(PlayerModel.HERO_HP_CHANGE,this.onDataChage);
         }
      }
      
      private function releaseBind() : void
      {
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this.uid);
         if(_loc1_)
         {
            _loc1_.removeEventListener(PlayerModel.HERO_HP_CHANGE,this.onDataChage);
         }
         if(this._watcher)
         {
            this._watcher.unwatch();
            this._watcher = null;
         }
      }
      
      private function onDataChage(param1:* = null) : void
      {
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(this.uid);
         if(_loc2_)
         {
            if(_loc2_.currentHP > _loc2_.maxHP * 0.3 && _loc2_.currentHP < _loc2_.maxHP * 0.6)
            {
               this.circleToHurtState();
            }
            else if(_loc2_.currentHP > 0 && _loc2_.currentHP < _loc2_.maxHP * 0.3)
            {
               this.circleToWeakState();
            }
            else if(_loc2_.currentHP <= 0 || _loc2_.isDead)
            {
               this.circleToDeadState();
            }
            else if(_loc2_.currentHP >= _loc2_.maxHP * 0.6)
            {
               this.circleToHealthState();
            }
         }
      }
      
      private function drawBackGround() : void
      {
         var _loc1_:uint = 0;
         switch(this._state_bg)
         {
            case this.STATE_BG_NULL:
               this._bitmap.bitmapData = null;
               _loc1_ = this.COLOR_BG_NULL;
               break;
            case this.STATE_BG_ACTIVE:
               this._bitmap.bitmapData = SourceManager.instance.getBitmapDataByName("battle_greenPoint");
               _loc1_ = this.COLOR_BG_ACTIVE;
               break;
            case this.STATE_BG_DEAD:
               this._bitmap.bitmapData = SourceManager.instance.getBitmapDataByName("battle_grayPoint");
               _loc1_ = this.COLOR_BG_DEAD;
               break;
            default:
               this._bitmap.bitmapData = null;
               _loc1_ = this.COLOR_BG_NULL;
         }
      }
      
      private function drawCircle() : void
      {
         var _loc1_:uint = 0;
         switch(this._state_circle)
         {
            case this.STATE_CIRCLE_HEALTH:
               this._bitmap.bitmapData = SourceManager.instance.getBitmapDataByName("battle_greenPoint");
               break;
            case this.STATE_CIRCLE_WEAK:
               this._bitmap.bitmapData = SourceManager.instance.getBitmapDataByName("battle_redPoint");
               break;
            case this.STATE_CIRCLE_HURT:
               this._bitmap.bitmapData = SourceManager.instance.getBitmapDataByName("battle_yellowPoint");
               break;
            case this.STATE_CIRCLE_DEAD:
            default:
               this._bitmap.bitmapData = SourceManager.instance.getBitmapDataByName("battle_grayPoint");
         }
      }
      
      public function get gid() : uint
      {
         return this._gid;
      }
      
      public function get uid() : uint
      {
         return this._uid;
      }
      
      public function set uid(param1:uint) : void
      {
         this._uid = param1;
         this.uid && this.bind();
      }
   }
}

