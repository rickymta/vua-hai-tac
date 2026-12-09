package controler.animation.baseAction
{
   import battleConfig.BattleConfiger;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.data.skill.SkillAndBuffXMLManager;
   import sourceManager.SourceManager;
   
   public final class BaseActionForShowActionType extends BaseAction implements IIgnorable
   {
      
      private var _actionAnimation:MovieClip;
      
      private var _hurtType:uint;
      
      private var _animationName:String;
      
      private var _container:Sprite;
      
      private var _startPoint:Point;
      
      private var _shake:BaseActionForShakeScreen;
      
      private var _skillid:uint;
      
      private var _yFix:int = -40;
      
      public function BaseActionForShowActionType(param1:Sprite, param2:uint, param3:Point, param4:uint)
      {
         super();
         this._hurtType = param2;
         this._skillid = param4;
         this._animationName = this.getMcName();
         this._container = param1;
         this._startPoint = param3;
      }
      
      override public function start() : void
      {
         var _loc1_:Boolean = false;
         if(this._animationName)
         {
            this._actionAnimation = SourceManager.instance.getMovieClipAnimation(this._animationName);
            this._container.addChild(this._actionAnimation);
            this._actionAnimation.addFrameScript(this._actionAnimation.totalFrames - 1,this.onEnd);
            this._actionAnimation.gotoAndPlay(2);
            this._actionAnimation.x = this._startPoint.x;
            this._actionAnimation.y = this._startPoint.y + this._yFix;
         }
         this.dispatchCompleteEvent();
         if(this._hurtType == 3)
         {
            _loc1_ = SkillAndBuffXMLManager.indexSkillMagicAttackNumberType(this._skillid) == 1;
            if(_loc1_)
            {
               this._shake = new BaseActionForShakeScreen(SourceManager.instance.mainContainer,true);
               this._shake.start();
            }
         }
      }
      
      private function onEnd() : void
      {
         if(this._actionAnimation)
         {
            this._actionAnimation.stop();
            this._actionAnimation.addFrameScript(this._actionAnimation.totalFrames - 1,null);
            if(this._actionAnimation.parent)
            {
               this._actionAnimation.parent.removeChild(this._actionAnimation);
            }
            this._actionAnimation = null;
         }
         if(this._container)
         {
            this._container = null;
         }
         this.dispatchCompleteEvent();
      }
      
      private function getMcName() : String
      {
         var _loc1_:Boolean = false;
         switch(this._hurtType)
         {
            case 1:
               this._animationName = null;
               break;
            case 2:
               this._animationName = "Dodge";
               break;
            case 3:
               this._animationName = "Criticals";
               break;
            case 4:
               this._animationName = "Block";
               break;
            case 5:
               this._animationName = "mianyi";
               break;
            default:
               _loc1_ = BattleConfiger.isReactionSkill(this._skillid);
               if(_loc1_)
               {
                  this._animationName = "fanji";
               }
         }
         return this._animationName;
      }
      
      override public function dispose() : void
      {
      }
   }
}

