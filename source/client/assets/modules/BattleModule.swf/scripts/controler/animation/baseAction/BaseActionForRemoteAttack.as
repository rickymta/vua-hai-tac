package controler.animation.baseAction
{
   import battleConfig.BattleConfiger;
   import controler.BattleConstNames;
   import display.AbBaseRenderItem;
   import display.IRenderAble;
   import display.RenderManager;
   import display.grid.Parallelogram;
   import flash.geom.Point;
   import game.data.skill.SkillAndBuffXMLManager;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.TransFormToolOfBattleNineGrid;
   
   public final class BaseActionForRemoteAttack extends BaseAction
   {
      
      private var _underAttackerPostion:Parallelogram;
      
      private var _attackerId:uint;
      
      private var _skillID:uint;
      
      private var _animation:AbBaseRenderItem;
      
      private var _totalDistance:uint = 0;
      
      private var _currentRunningTime:uint = 0;
      
      private var _xStepMove:int;
      
      private var _yStepMove:int;
      
      private var _bulletTail:AbBaseRenderItem;
      
      public function BaseActionForRemoteAttack(param1:uint, param2:uint, param3:Parallelogram)
      {
         super();
         this._underAttackerPostion = param3;
         this._attackerId = param2;
         this._skillID = param1;
      }
      
      override public function start() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Point = null;
         var _loc8_:Point = null;
         var _loc9_:uint = 0;
         var _loc10_:String = null;
         var _loc11_:Number = NaN;
         var _loc12_:int = 0;
         var _loc13_:uint = 0;
         var _loc1_:uint = uint(SkillAndBuffXMLManager.indexSkillActionPotion(this._skillID));
         var _loc2_:Boolean = BattleConfiger.getInstance().isRageSkill(this._skillID);
         var _loc3_:PlayerModel = PlayerListModel.instance.indexPlayer(this._attackerId);
         var _loc4_:PlayerModel = PlayerListModel.instance.indexPlayer(this._underAttackerPostion.playerID);
         var _loc5_:String = SkillAndBuffXMLManager.indexRemoteSkillActionName(this._skillID);
         this._currentRunningTime = 5;
         if(Boolean(_loc5_ != null && _loc5_ != "") && Boolean(_loc3_) && Boolean(this._underAttackerPostion))
         {
            this._animation = SourceManager.instance.getRenderItem(_loc5_);
            this._animation.loop = true;
            this._animation.mouseChildren = false;
            this._animation.mouseEnabled = false;
            _loc6_ = this._underAttackerPostion.teamid == 1;
            if(_loc1_ == BattleConstNames.REMOTE || _loc1_ == BattleConstNames.REMOTE_FIX)
            {
               if(_loc2_)
               {
                  _loc7_ = new Point(_loc3_.playerUI.currentPosition.x + _loc3_.playerUI.rageSkillRomotePoint.x,_loc3_.playerUI.currentPosition.y + _loc3_.playerUI.rageSkillRomotePoint.y);
               }
               else
               {
                  _loc7_ = new Point(_loc3_.playerUI.currentPosition.x + _loc3_.playerUI.attackRomotePoint.x,_loc3_.playerUI.currentPosition.y + _loc3_.playerUI.attackRomotePoint.y);
               }
            }
            else
            {
               _loc7_ = new Point(_loc3_.playerUI.currentPosition.x,_loc3_.playerUI.currentPosition.y);
            }
            if(_loc4_)
            {
               if(_loc1_ == BattleConstNames.REMOTE_FEET)
               {
                  _loc8_ = new Point(this._underAttackerPostion.centerPoint.x,this._underAttackerPostion.centerPoint.y);
               }
               else if(_loc4_.teamid == 1)
               {
                  _loc8_ = new Point(this._underAttackerPostion.centerPoint.x,this._underAttackerPostion.centerPoint.y + _loc4_.playerUI.heartPoint.y);
               }
               else
               {
                  _loc8_ = new Point(this._underAttackerPostion.centerPoint.x,this._underAttackerPostion.centerPoint.y + _loc4_.playerUI.heartPoint.y);
               }
            }
            else
            {
               _loc8_ = new Point(this._underAttackerPostion.centerPoint.x,this._underAttackerPostion.centerPoint.y);
            }
            _loc9_ = 30;
            if(this._animation.speed != null)
            {
               _loc12_ = int(this._animation.speed.charAt(this._animation.speed.length - 1));
               _loc9_ *= _loc12_;
            }
            this._animation.x = _loc7_.x;
            this._animation.y = _loc7_.y;
            _loc10_ = _loc5_.split("_")[1];
            _loc10_ = "tail" + "_" + _loc10_;
            if(SourceManager.instance.hasDefine(_loc10_))
            {
               this._bulletTail = SourceManager.instance.getRenderItem(_loc10_);
               this._bulletTail.loop = true;
               this._bulletTail.x = _loc7_.x;
               this._bulletTail.y = _loc7_.y;
               this._bulletTail.mouseChildren = false;
               this._bulletTail.mouseEnabled = false;
            }
            this._totalDistance += uint(Math.sqrt((_loc8_.x - _loc7_.x) * (_loc8_.x - _loc7_.x) + (_loc8_.y - _loc7_.y) * (_loc8_.y - _loc7_.y)) / _loc9_);
            this._xStepMove = (_loc8_.x - _loc7_.x) / this._totalDistance;
            this._yStepMove = (_loc8_.y - _loc7_.y) / this._totalDistance;
            this._totalDistance += 1;
            if(_loc6_)
            {
               TransFormToolOfBattleNineGrid.flop(this._animation);
               this._bulletTail && TransFormToolOfBattleNineGrid.flop(this._bulletTail);
            }
            _loc11_ = Math.round(Math.atan2(_loc8_.y - _loc7_.y,_loc8_.x - _loc7_.x) * 180 / Math.PI) % 360;
            if(_loc6_)
            {
               _loc11_ -= 180;
            }
            this._animation.rotation = _loc11_;
            this._bulletTail && (this._bulletTail.rotation = _loc11_);
            if(this.deepStart > -1)
            {
               _loc13_ = this.deepStart + RenderManager.instance.getSameLineAnmiationNumber(this.yIndex);
               if(SourceManager.instance.warLayer.numChildren - 1 >= _loc13_)
               {
                  SourceManager.instance.warLayer.addChildAt(this._animation,_loc13_);
                  this._bulletTail && SourceManager.instance.warLayer.addChildAt(this._bulletTail,_loc13_);
               }
               else
               {
                  this._bulletTail && SourceManager.instance.warLayer.addChild(this._bulletTail);
                  SourceManager.instance.warLayer.addChild(this._animation);
               }
            }
            else
            {
               SourceManager.instance.warLayer.addChild(this._animation);
            }
            RenderManager.instance.addToRenderList(this._animation);
            RenderManager.instance.addToRenderList(this);
         }
         else
         {
            this.dispatchCompleteEvent();
         }
      }
      
      override public function upDate() : void
      {
         ++this._currentRunningTime;
         if(this._currentRunningTime < this._totalDistance)
         {
            this._animation.x += this._xStepMove;
            this._animation.y += this._yStepMove;
            if(this._bulletTail != null)
            {
               this._bulletTail.upDate();
               this._bulletTail.x = this._animation.x;
               this._bulletTail.y = this._animation.y;
            }
         }
         else
         {
            if(this._bulletTail != null)
            {
               this._bulletTail.resetAnimation();
               this._bulletTail.loop = false;
               RenderManager.instance.addToIgnorAbleList(this._bulletTail as IRenderAble);
            }
            RenderManager.instance.removeFromRenderList(this);
            this.removeAnimation();
            this.dispatchPreCompleteEvent();
            this.dispatchCompleteEvent();
         }
      }
      
      private function removeAnimation() : void
      {
         if(this._animation)
         {
            if(this._animation.parent)
            {
               this._animation.parent.removeChild(this._animation);
               this._animation.rotation = 0;
            }
            RenderManager.instance.removeFromRenderList(this._animation);
         }
      }
      
      override public function dispose() : void
      {
         this.removeAnimation();
         RenderManager.instance.removeFromRenderList(this);
         this._animation = null;
         super.dispose();
      }
   }
}

