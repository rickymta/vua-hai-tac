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
   import util.BezierInstance;
   import util.TransFormToolOfBattleNineGrid;
   
   public final class BaseActionForBezierRomoteAttack extends BaseAction
   {
      
      private static var testIdStatic:int = 0;
      
      private var bezier:BezierInstance;
      
      private var underAttackerPostion:Parallelogram;
      
      private var attackerid:uint;
      
      private var skillID:uint;
      
      private var animation:AbBaseRenderItem;
      
      private var totalTime:uint = 0;
      
      private var currentRunningTime:uint = 0;
      
      private var xStepMove:int;
      
      private var yStepMove:int;
      
      private var bulletTail:AbBaseRenderItem;
      
      private var testId:int;
      
      public function BaseActionForBezierRomoteAttack(param1:uint, param2:uint, param3:Parallelogram)
      {
         super();
         this.underAttackerPostion = param3;
         this.attackerid = param2;
         this.skillID = param1;
         this.testId = testIdStatic++;
      }
      
      override public function start() : void
      {
         var _loc5_:String = null;
         var _loc6_:Boolean = false;
         var _loc7_:Point = null;
         var _loc8_:Point = null;
         var _loc9_:uint = 0;
         var _loc10_:String = null;
         var _loc11_:Point = null;
         var _loc12_:Number = NaN;
         var _loc13_:Array = null;
         var _loc14_:int = 0;
         var _loc15_:uint = 0;
         this.bezier = new BezierInstance();
         var _loc1_:uint = SkillAndBuffXMLManager.indexSkillActionPotion(this.skillID);
         var _loc2_:Boolean = BattleConfiger.getInstance().isRageSkill(this.skillID);
         var _loc3_:PlayerModel = PlayerListModel.instance.indexPlayer(this.attackerid);
         var _loc4_:PlayerModel = PlayerListModel.instance.indexPlayer(this.underAttackerPostion.playerID);
         _loc5_ = SkillAndBuffXMLManager.indexRemoteSkillActionName(this.skillID);
         this.currentRunningTime = 0;
         if(Boolean(_loc5_ != null && _loc5_ != "") && Boolean(_loc3_) && Boolean(this.underAttackerPostion))
         {
            this.animation = SourceManager.instance.getRenderItem(_loc5_);
            this.animation.loop = true;
            this.animation.mouseChildren = false;
            this.animation.mouseEnabled = false;
            _loc6_ = this.underAttackerPostion.teamid == 1;
            if(_loc2_)
            {
               _loc7_ = new Point(_loc3_.playerUI.currentPosition.x + _loc3_.playerUI.rageSkillRomotePoint.x,_loc3_.playerUI.currentPosition.y + _loc3_.playerUI.rageSkillRomotePoint.y);
            }
            else
            {
               _loc7_ = new Point(_loc3_.playerUI.currentPosition.x + _loc3_.playerUI.attackRomotePoint.x,_loc3_.playerUI.currentPosition.y + _loc3_.playerUI.attackRomotePoint.y);
            }
            if(_loc4_)
            {
               if(_loc1_ == BattleConstNames.REMOTE_FEET)
               {
                  _loc8_ = new Point(this.underAttackerPostion.centerPoint.x,this.underAttackerPostion.centerPoint.y);
               }
               else if(_loc4_.teamid == 1)
               {
                  _loc8_ = new Point(this.underAttackerPostion.centerPoint.x,this.underAttackerPostion.centerPoint.y + _loc4_.playerUI.heartPoint.y);
               }
               else
               {
                  _loc8_ = new Point(this.underAttackerPostion.centerPoint.x,this.underAttackerPostion.centerPoint.y + _loc4_.playerUI.heartPoint.y);
               }
            }
            else
            {
               _loc8_ = new Point(this.underAttackerPostion.centerPoint.x,this.underAttackerPostion.centerPoint.y);
            }
            _loc9_ = 40;
            if(this.animation.speed != null)
            {
               _loc14_ = int(this.animation.speed.charAt(this.animation.speed.length - 1));
               _loc9_ *= _loc14_;
            }
            this.animation.x = _loc7_.x;
            this.animation.y = _loc7_.y;
            _loc10_ = _loc5_.split("_")[1];
            _loc10_ = "tail" + "_" + _loc10_;
            if(SourceManager.instance.hasDefine(_loc10_))
            {
               this.bulletTail = SourceManager.instance.getRenderItem(_loc10_);
               this.bulletTail.loop = true;
               this.bulletTail.x = _loc7_.x;
               this.bulletTail.y = _loc7_.y;
               this.bulletTail.mouseChildren = false;
               this.bulletTail.mouseEnabled = false;
            }
            if(_loc8_.x > _loc7_.x)
            {
               _loc11_ = new Point(_loc8_.x * 0.5 + Math.random() * ((_loc8_.x - _loc7_.x) / 4),90 * Math.random());
            }
            else
            {
               _loc11_ = new Point(_loc7_.x * 0.5 + Math.random() * ((_loc7_.x - _loc8_.x) / 4),90 * Math.random());
            }
            if(Math.random() > 0.5)
            {
               _loc11_.y *= -1;
            }
            if(_loc7_.y < _loc8_.y)
            {
               _loc11_.y += _loc8_.y;
            }
            else
            {
               _loc11_.y += _loc7_.y;
            }
            this.totalTime += uint(Math.sqrt((_loc8_.x - _loc7_.x) * (_loc8_.x - _loc7_.x) + (_loc8_.y - _loc7_.y) * (_loc8_.y - _loc7_.y)) / _loc9_);
            this.totalTime = this.bezier.init(_loc7_,_loc11_,_loc8_,50);
            this.xStepMove = (_loc8_.x - _loc7_.x) / this.totalTime;
            this.yStepMove = (_loc8_.y - _loc7_.y) / this.totalTime;
            if(_loc6_)
            {
               TransFormToolOfBattleNineGrid.flop(this.animation);
               this.bulletTail && TransFormToolOfBattleNineGrid.flop(this.bulletTail);
            }
            _loc12_ = Math.round(Math.atan2(_loc8_.y - _loc7_.y,_loc8_.x - _loc7_.x) * 180 / Math.PI) % 360;
            _loc13_ = this.bezier.getAnchorPoint(1);
            if(_loc6_)
            {
               _loc13_[2] -= 180;
               this.animation.rotation = -180;
               this.bulletTail && (this.bulletTail.rotation = -180);
            }
            if(this.deepStart > -1)
            {
               _loc15_ = this.deepStart + RenderManager.instance.getSameLineAnmiationNumber(this.yIndex);
               if(SourceManager.instance.warLayer.numChildren - 1 >= _loc15_)
               {
                  SourceManager.instance.warLayer.addChildAt(this.animation,_loc15_);
                  this.bulletTail && SourceManager.instance.warLayer.addChildAt(this.bulletTail,_loc15_);
               }
               else
               {
                  this.bulletTail && SourceManager.instance.warLayer.addChild(this.bulletTail);
                  SourceManager.instance.warLayer.addChild(this.animation);
               }
            }
            else
            {
               SourceManager.instance.warLayer.addChild(this.animation);
            }
            this.currentRunningTime = 3;
            RenderManager.instance.addToRenderList(this.animation);
            RenderManager.instance.addToRenderList(this);
         }
         else
         {
            this.dispatchCompleteEvent();
         }
      }
      
      override public function upDate() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Boolean = false;
         if(this.currentRunningTime < this.totalTime)
         {
            _loc1_ = this.bezier.getAnchorPoint(this.currentRunningTime);
            _loc2_ = this.underAttackerPostion.teamid == 1;
            if(_loc2_)
            {
               _loc1_[2] -= 180;
            }
            this.animation.x = _loc1_[0];
            this.animation.y = _loc1_[1];
            this.animation.rotation = _loc1_[2];
            if(this.bulletTail != null)
            {
               this.bulletTail.upDate();
               this.bulletTail.x = this.animation.x;
               this.bulletTail.y = this.animation.y;
               this.bulletTail.rotation = this.animation.rotation;
            }
         }
         else
         {
            if(this.bulletTail != null)
            {
               this.bulletTail.resetAnimation();
               this.bulletTail.loop = false;
               RenderManager.instance.addToIgnorAbleList(this.bulletTail as IRenderAble);
            }
            RenderManager.instance.removeFromRenderList(this);
            this.removeAnimation();
            this.dispatchPreCompleteEvent();
            this.dispatchCompleteEvent();
         }
         ++this.currentRunningTime;
      }
      
      private function removeAnimation() : void
      {
         if(this.animation)
         {
            if(this.animation.parent)
            {
               this.animation.parent.removeChild(this.animation);
               this.animation.rotation = 0;
            }
            RenderManager.instance.removeFromRenderList(this.animation);
         }
      }
      
      override public function dispose() : void
      {
         this.bezier = null;
         this.removeAnimation();
         RenderManager.instance.removeFromRenderList(this);
         this.animation = null;
         super.dispose();
      }
   }
}

