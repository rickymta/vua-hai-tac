package controler.animation.baseAction
{
   import controler.BattleConstNames;
   import controler.animation.ADT.DefenseADT;
   import controler.animation.EVENT_NAME;
   import display.AbBaseRenderItem;
   import display.RenderManager;
   import display.grid.Parallelogram;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.TransFormToolOfBattleNineGrid;
   
   public final class BaseActionForRemoteMulityUnderAttackThenStand extends BaseAction implements IRepeatAble
   {
      
      private var _attackerId:uint;
      
      private var _underAttackerId:uint;
      
      private var _underAttackAnimtion:BaseActionForPlayAnimation;
      
      private var _standAnimation:AbBaseRenderItem;
      
      private var _state:String;
      
      private var _player:PlayerModel;
      
      private var _playerUIType:String;
      
      private var _totalDamage:int;
      
      private var _totalDamageTimes:int;
      
      private var _currentDamageTime:uint;
      
      private var _damageList:Array;
      
      private var _hasStart:Boolean;
      
      private var _rageData:Array;
      
      private var _hitEffectName:String;
      
      private var _skillEffectName:String;
      
      private var _underAttackAction:BaseAction;
      
      private var _underAttackType:int;
      
      private var _remoteAnimationLine:Vector.<BaseActionForBezierRomoteAttack>;
      
      private var _skillId:uint;
      
      private var _attackTimeSpace:uint;
      
      private var _recallTime:uint;
      
      private var _underHitEffectName:String;
      
      private var _totalHurt:int;
      
      private var _shake:BaseActionForShakeScreen;
      
      public var changeColorLastHit:Boolean;
      
      public var randomPosition:Boolean = false;
      
      public var shakeEnable:Boolean;
      
      public var showDamageRealTime:Boolean = true;
      
      public var fatal:Boolean;
      
      private const STATE_STAND:String = "STATE_STAND";
      
      private const STATE_UNDERATTACK:String = "STATE_UNDERATTACK";
      
      private var _defendADT:DefenseADT;
      
      private var _specialDamageTimes:int;
      
      public function BaseActionForRemoteMulityUnderAttackThenStand(param1:uint, param2:uint, param3:int, param4:int, param5:BaseAction, param6:int, param7:String = "", param8:String = "", param9:String = "", param10:Array = null, param11:uint = 0, param12:DefenseADT = null)
      {
         super();
         this._currentDamageTime = 0;
         this._skillId = param11;
         this._attackerId = param1;
         this._underAttackerId = param2;
         this._totalDamage = param3;
         this._totalDamageTimes = param4;
         this._defendADT = param12;
         var _loc13_:* = param4;
         var _loc14_:Array = [];
         if(this._defendADT)
         {
            if(this._defendADT.windDamage > 0)
            {
               _loc13_--;
            }
            if(this._defendADT.thuderDamage > 0)
            {
               _loc13_--;
            }
            if(this._defendADT.waterDamage > 0)
            {
               _loc13_--;
            }
            if(this._defendADT.fireDamage > 0)
            {
               _loc13_--;
            }
         }
         this._damageList = this.getDamageArr(this._totalDamageTimes,this._totalDamage);
         this._specialDamageTimes = this._totalDamageTimes - _loc13_;
         this._underAttackAction = param5;
         this._underHitEffectName = param7;
         this._hitEffectName = param8;
         this._skillEffectName = param9;
         this._rageData = param10;
         this._underAttackType = param6;
         this._remoteAnimationLine = new Vector.<BaseActionForBezierRomoteAttack>();
         this._player = PlayerListModel.instance.indexPlayer(this._underAttackerId);
      }
      
      override public function start() : void
      {
         var _loc1_:PlayerModel = null;
         var _loc2_:BaseActionForShowActionType = null;
         var _loc3_:Point = null;
         this._totalHurt = 0;
         if(Boolean(this._player) && !this._hasStart)
         {
            this.removeUnderAttackAnimation();
            this.removeStandAnimation();
            this.addStandAnimation();
            this.addRemoteAnimation();
            RenderManager.instance.addToRenderList(this);
         }
         if(this.fatal && this._attackerId > 0)
         {
            _loc1_ = PlayerListModel.instance.indexPlayer(this._attackerId);
            if(Boolean(_loc1_) && !this._hasStart)
            {
               _loc3_ = new Point(_loc1_.playerUI.currentPosition.x + _loc1_.playerUI.headPoint.x,_loc1_.playerUI.currentPosition.y + _loc1_.playerUI.headPoint.y - 10);
               _loc2_ = new BaseActionForShowActionType(SourceManager.instance.warLayer,3,_loc3_,0);
               RenderManager.instance.addToIgnorAbleList(_loc2_);
               _loc2_.start();
            }
         }
         this._hasStart = true;
      }
      
      public function addRemoteAnimation() : void
      {
         var _loc2_:BaseActionForBezierRomoteAttack = null;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._underAttackerId);
         if(_loc1_)
         {
            _loc2_ = new BaseActionForBezierRomoteAttack(this._skillId,this._attackerId,_loc1_.postion);
            _loc2_.addEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneRemoteAnimationEnd);
            this._remoteAnimationLine.push(_loc2_);
            _loc2_.start();
         }
      }
      
      private function handleOneRemoteAnimationEnd(param1:Event) : void
      {
         var _loc2_:BaseActionForBezierRomoteAttack = null;
         ++this._currentDamageTime;
         this.removeStandAnimation();
         this.removeUnderAttackAnimation();
         this.addUnderAttackAnimation();
         param1.stopImmediatePropagation();
         (param1.target as EventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneRemoteAnimationEnd);
         if(this._remoteAnimationLine.length > 0)
         {
            _loc2_ = this._remoteAnimationLine.shift();
            if(_loc2_)
            {
               _loc2_.dispose();
               _loc2_ = null;
            }
         }
         this.showDamageEff();
         if(this._currentDamageTime == this._totalDamageTimes)
         {
            this.dispatchCompleteEvent();
         }
      }
      
      protected function onUnderAttackEnd(param1:Event) : void
      {
         this.removeUnderAttackAnimation();
         if(Boolean(this._player) && !this._player.isDead)
         {
            this.addStandAnimation();
         }
         else
         {
            this.removeStandAnimation();
         }
      }
      
      override public function upDate() : void
      {
         if(this._state == this.STATE_UNDERATTACK)
         {
            ++this._attackTimeSpace;
            if(this._underAttackAction)
            {
               this._underAttackAction.upDate();
            }
         }
         else if(this._standAnimation)
         {
            this._standAnimation.upDate();
         }
      }
      
      private function addUnderAttackAnimation() : void
      {
         this._state = this.STATE_UNDERATTACK;
         if(this._player)
         {
            if(this._underAttackAction)
            {
               this._underAttackAction.addEventListener(EVENT_NAME.BASE_ACTION_END,this.onUnderAttackEnd);
            }
            this._underAttackAction.start();
         }
         else
         {
            this.dispose();
            this.dispatchCompleteEvent();
         }
      }
      
      protected function showDamageEff(param1:Event = null) : void
      {
         var _loc2_:BaseActionForPlayAnimation = null;
         var _loc3_:BaseActionForPlayAnimation = null;
         var _loc4_:BaseActionForPlayAnimation = null;
         var _loc6_:int = 0;
         var _loc7_:BaseActionForShowHurtValue = null;
         var _loc8_:BaseActionForShowHpChangeAnimation = null;
         if(param1 != null)
         {
            param1.stopImmediatePropagation();
            (param1.target as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.showDamageEff);
         }
         var _loc5_:Point = this._player.postion.centerPoint.clone();
         if(this.randomPosition && this._attackTimeSpace < 6)
         {
            _loc5_.x += SourceManager.getRandomInt(-this._player.playerUI.roleWidth / 4,this._player.playerUI.roleWidth / 4);
            _loc5_.y += SourceManager.getRandomInt(this._player.playerUI.heartPoint.y,this._player.playerUI.heartPoint.y / 2);
         }
         else
         {
            _loc5_ = this._player.playerUI.heartPoint.clone();
         }
         if(this._underHitEffectName != null && this._underHitEffectName != "" && this._underAttackType != 2)
         {
            _loc4_ = new BaseActionForPlayAnimation(this._underHitEffectName,SourceManager.instance.underAnimationLayer,_loc5_);
            SourceManager.instance.pushGabage(_loc4_);
            _loc4_.start();
         }
         if(this._hitEffectName != null && this._hitEffectName != "" && this._underAttackType != 2)
         {
            _loc3_ = new BaseActionForPlayAnimation(this._hitEffectName,SourceManager.instance.animationCanvas,_loc5_);
            SourceManager.instance.pushGabage(_loc3_);
            _loc3_.start();
         }
         if(this._skillEffectName != null && this._skillEffectName != "")
         {
            _loc2_ = new BaseActionForPlayAnimation(this._skillEffectName,SourceManager.instance.animationCanvas,this._player.postion.centerPoint.clone().add(this._player.playerUI.heartPoint));
            SourceManager.instance.pushGabage(_loc2_);
            _loc2_.start();
         }
         if(Boolean(this._damageList) && this._damageList.length > 0)
         {
            _loc6_ = this._damageList.shift();
            if(_loc6_ != 0)
            {
               this._totalHurt += _loc6_;
               if(this.fatal)
               {
                  _loc7_ = new BaseActionForShowHurtValue(this._underAttackerId,_loc6_,this._rageData,null,BattleConstNames.KILL_INDEX);
               }
               else
               {
                  _loc7_ = new BaseActionForShowHurtValue(this._underAttackerId,_loc6_,this._rageData);
               }
               _loc8_ = new BaseActionForShowHpChangeAnimation(this._underAttackerId,_loc6_);
               SourceManager.instance.pushGabage(_loc7_);
               SourceManager.instance.pushGabage(_loc8_);
               this._rageData = null;
               _loc7_.sendHpEvent = this.showDamageRealTime;
               _loc7_.start();
               _loc8_.start();
               if(this.shakeEnable)
               {
                  this._shake = new BaseActionForShakeScreen(SourceManager.instance.mainContainer,false,false,_loc6_ != 0);
                  SourceManager.instance.pushGabage(this._shake);
                  this._shake.start();
               }
            }
         }
         if(Boolean(this._defendADT) && Boolean(this._specialDamageTimes > 0) && this._damageList.length == 1)
         {
            this.showSpecialDamage(this._defendADT.windDamage,BattleConstNames.WIND_INDEX);
            this.showSpecialDamage(this._defendADT.thuderDamage,BattleConstNames.THUDER_INDEX);
            this.showSpecialDamage(this._defendADT.waterDamage,BattleConstNames.WATER_INDEX);
            this.showSpecialDamage(this._defendADT.fireDamage,BattleConstNames.FIRE_INDEX);
            --this._specialDamageTimes;
         }
      }
      
      private function showSpecialDamage(param1:int, param2:int) : void
      {
         var _loc4_:BaseActionForShowHurtValue = null;
         var _loc5_:BaseActionForShowHpChangeAnimation = null;
         var _loc3_:int = param1;
         if(_loc3_ != 0)
         {
            this._totalHurt += _loc3_;
            _loc4_ = new BaseActionForShowHurtValue(this._underAttackerId,_loc3_,this._rageData,null,param2);
            _loc5_ = new BaseActionForShowHpChangeAnimation(this._underAttackerId,_loc3_);
            SourceManager.instance.pushGabage(_loc4_);
            SourceManager.instance.pushGabage(_loc5_);
            this._rageData = null;
            _loc4_.sendHpEvent = this.showDamageRealTime;
            _loc4_.start();
            _loc5_.start();
            if(this.shakeEnable)
            {
               this._shake = new BaseActionForShakeScreen(SourceManager.instance.mainContainer,false,false,_loc3_ != 0);
               SourceManager.instance.pushGabage(this._shake);
               this._shake.start();
            }
         }
      }
      
      private function addChildToStage(param1:DisplayObject) : void
      {
         if(this.deepStart > -1)
         {
            refreshDeep();
            if(SourceManager.instance.warLayer.numChildren - 1 >= this._animationDeep)
            {
               SourceManager.instance.warLayer.addChildAt(param1,_animationDeep);
            }
            else
            {
               SourceManager.instance.warLayer.addChild(param1);
            }
         }
         else
         {
            SourceManager.instance.warLayer.addChild(param1);
         }
      }
      
      private function removeUnderAttackAnimation() : void
      {
         if(this._underAttackAction)
         {
            this._underAttackAction.removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onUnderAttackEnd);
            this._underAttackAction.removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.showDamageEff);
            this._underAttackAction.dispose();
         }
      }
      
      private function addStandAnimation() : void
      {
         var _loc2_:String = null;
         this.removeStandAnimation();
         this._state = this.STATE_STAND;
         var _loc1_:Parallelogram = this._player.postion;
         if(_loc1_)
         {
            _loc2_ = SourceManager.instance.getRoleActionName("stand",this._player.materialName);
            this._standAnimation = SourceManager.instance.getRenderItem(_loc2_);
            if(_loc1_.needFlop)
            {
               TransFormToolOfBattleNineGrid.flop(this._standAnimation);
            }
            this.addChildToStage(this._standAnimation);
            TransFormToolOfBattleNineGrid.mouseUnable(this._standAnimation);
            this._standAnimation.loop = false;
            this._standAnimation.x = this._player.playerUI.currentPosition.x;
            this._standAnimation.y = this._player.playerUI.currentPosition.y;
         }
      }
      
      private function removeStandAnimation() : void
      {
         if(this._standAnimation)
         {
            if(this._standAnimation.parent)
            {
               this._standAnimation.parent.removeChild(this._standAnimation);
               this._standAnimation.dispose();
            }
            this._standAnimation = null;
         }
      }
      
      public function play(param1:Object = null) : void
      {
         ++this._recallTime;
         this._player = PlayerListModel.instance.indexPlayer(this._underAttackerId);
         this._attackTimeSpace = 0;
         if(this._hasStart)
         {
            this.removeStandAnimation();
            this.removeUnderAttackAnimation();
            this.addStandAnimation();
            this.addRemoteAnimation();
         }
         else
         {
            this.start();
         }
      }
      
      public function getDamageArr(param1:int = 5, param2:int = 100) : Array
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:uint = 0;
         var _loc3_:uint = uint(this.jiecheng(param1));
         var _loc4_:Array = [];
         if(param2 > _loc3_)
         {
            _loc5_ = param2 % _loc3_;
            _loc6_ = param2 - param2 % _loc3_;
            _loc7_ = _loc6_ / _loc3_;
            _loc8_ = 1;
            while(_loc8_ <= param1)
            {
               _loc9_ = _loc7_ * _loc8_;
               _loc4_.push(_loc9_);
               _loc8_++;
            }
            _loc4_[param1 - 1] += _loc5_;
         }
         else
         {
            _loc10_ = int(param2 / param1);
            _loc11_ = param2 - param1 * _loc10_;
            _loc12_ = 0;
            while(_loc12_ < param1)
            {
               _loc4_.push(_loc10_);
               _loc12_++;
            }
            _loc4_[_loc4_.length - 1] = int(_loc4_[_loc4_.length - 1]) + _loc11_;
         }
         return _loc4_;
      }
      
      public function jiecheng(param1:uint) : int
      {
         var _loc2_:uint = 1;
         var _loc3_:uint = 0;
         while(param1 >= _loc2_)
         {
            _loc3_ += _loc2_;
            _loc2_++;
         }
         return _loc3_;
      }
      
      override public function dispose() : void
      {
         RenderManager.instance.removeFromRenderList(this);
         this.removeStandAnimation();
         if(this._remoteAnimationLine)
         {
            this._remoteAnimationLine.length = 0;
         }
         this.removeUnderAttackAnimation();
         if(this._underAttackAction)
         {
            this._underAttackAction.dispose();
            this._underAttackAction = null;
         }
         super.dispose();
         this._hasStart = false;
         this._player = null;
         if(this._rageData != null)
         {
            this._rageData.length = 0;
         }
      }
   }
}

