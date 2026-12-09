package controler.animation.baseAction
{
   import battleConfig.BattleConfiger;
   import display.AbBaseRenderItem;
   import display.Buff;
   import display.PlayerRole;
   import display.RenderManager;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.geom.Point;
   import game.data.skill.SkillAndBuffXMLManager;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.TransFormToolOfBattleNineGrid;
   
   public final class BaseActionForAttackAction extends BaseAction
   {
      
      private var _animation:AbBaseRenderItem;
      
      private var _animationName:String;
      
      private var _startPoint:Point;
      
      private var _addBuff:Boolean;
      
      private var _buffid:uint;
      
      private var _role:PlayerRole;
      
      private var _reverse:Boolean;
      
      private var _container:DisplayObjectContainer;
      
      private var _buff:Buff;
      
      private var _buffAddTime:uint;
      
      private var _moveList:Vector.<AbBaseRenderItem>;
      
      private var _skill:uint;
      
      private var _underAtt:PlayerModel;
      
      private var _disposed:Boolean;
      
      private var _dispatchEnd:Boolean;
      
      public var attackerid:uint;
      
      public function BaseActionForAttackAction(param1:uint, param2:String, param3:DisplayObjectContainer, param4:Point, param5:Boolean = false, param6:Boolean = false, param7:uint = 0, param8:PlayerRole = null, param9:uint = 0, param10:PlayerModel = null)
      {
         super();
         this._skill = param1;
         var _loc11_:Boolean = BattleConfiger.getInstance().isRageSkill(this._skill);
         this._reverse = param5;
         this._animationName = SourceManager.instance.getRoleActionName(param2,param8.roleType);
         param8 && (this._startPoint = param8.currentPosition) || (this._startPoint = param4);
         this._container = param3;
         this._role = param8;
         if(param6)
         {
            this._addBuff = param6;
            this._buffid = param7;
            this._buffAddTime = param9;
         }
         this._underAtt = param10;
      }
      
      private function iniBuff() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc1_:Vector.<Buff> = this._role.buffList;
         if(Boolean(_loc1_) && _loc1_.length > 0)
         {
            this._moveList = new Vector.<AbBaseRenderItem>();
            this._role.removeALlBuffUI();
            _loc2_ = this._role.buffList.length;
            _loc3_ = uint(this._animation.parent.getChildIndex(this._animation));
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               this._container.addChildAt(_loc1_[_loc4_],_loc3_ + _loc4_);
               _loc1_[_loc4_].x = this._startPoint.x;
               _loc1_[_loc4_].y = this._startPoint.y + this._role.headPoint.y + PlayerRole.BUFF_Y_FIX;
               this._moveList.push(_loc1_[_loc4_] as AbBaseRenderItem);
               _loc4_++;
            }
         }
      }
      
      private function addBuffAnimation() : void
      {
         this.removeBuff();
         if(this._addBuff)
         {
            this._role.addBuff(this._buffid);
         }
         this._buff = new Buff(this._buffid);
         this._container.addChild(this._buff);
         this._buff.x = this._startPoint.x;
         this._buff.y = this._startPoint.y + this._role.headPoint.y;
         RenderManager.instance.addToRenderList(this._buff);
      }
      
      private function removeBuff() : void
      {
         if(this._buff)
         {
            RenderManager.instance.removeFromRenderList(this._buff);
            if(this._buff.parent)
            {
               this._buff.parent.removeChild(this._buff);
            }
            this._buff.dispose();
            this._buff = null;
         }
      }
      
      override public function get animationDeep() : uint
      {
         if(Boolean(this._animation) && Boolean(this._animation.parent))
         {
            return this._animation.parent.getChildIndex(this._animation);
         }
         return this._animationDeep;
      }
      
      override public function start() : void
      {
         var _loc3_:BaseActionForIgnoreAnimationToRole = null;
         if(this._disposed)
         {
            return;
         }
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this.attackerid);
         if(Boolean(_loc1_) && _loc1_.isDead)
         {
            this.dispatchCompleteEvent();
            return;
         }
         if(this._role)
         {
            RenderManager.instance.checkRoleStandAction(this._role.uid);
         }
         this._animation = SourceManager.instance.getRenderItem(this._animationName);
         this._animation.loop = false;
         if(Boolean(this._animationDeep < 0) && Boolean(this._role) && Boolean(this._role.parent))
         {
            this._animationDeep = this._role.parent.getChildIndex(this._role);
         }
         if(this._animationDeep > 0)
         {
            if(this._container.numChildren > this._animationDeep + 1)
            {
               this._container.addChildAt(this._animation,this._animationDeep + 1);
            }
            else
            {
               this._container.addChild(this._animation);
            }
         }
         else
         {
            this._container.addChild(this._animation);
         }
         this._animation.x = this._startPoint.x;
         this._animation.y = this._startPoint.y;
         this._animation.addEventListener(this._animation.EVENT_END,this.onAnimationEnd);
         this._animation.addEventListener(this._animation.EVENT_PRE_END,this.onAnimationPreEnd);
         if(this._reverse)
         {
            TransFormToolOfBattleNineGrid.flop(this._animation);
         }
         RenderManager.instance.addToRenderList(this);
         if(this._addBuff && this._buffAddTime == 0)
         {
            this.addBuffAnimation();
         }
         var _loc2_:Boolean = BattleConfiger.getInstance().isRageSkill(this._skill);
         if(_loc2_)
         {
            if(Boolean(_loc1_) && !SourceManager.instance.hasDefine(SourceManager.instance.getRageSkillName(_loc1_.materialName)))
            {
               _loc3_ = new BaseActionForIgnoreAnimationToRole(this.attackerid,"battle_baoqi");
               _loc3_.start();
            }
         }
      }
      
      private function onAnimationEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this._dispatchEnd = true;
         if(Boolean(this._role.buffList) && this._role.buffList.length > 0)
         {
            this._role.removeALlBuffUI();
            this._role.addAllBuffUI();
         }
         var _loc2_:Boolean = BattleConfiger.getInstance().isRageSkill(this._skill);
         var _loc3_:Boolean = Boolean(SkillAndBuffXMLManager.skillNeedRemove(this._skill));
         if(_loc2_ && _loc3_)
         {
            if(Math.abs(this._animation.currentBitmapPositon.x) > this._animation.width * 2)
            {
               if(!this._reverse)
               {
                  this._role.currentPosition.x = this._animation.x + this._animation.currentBitmapPositon.x;
               }
               else
               {
                  this._role.currentPosition.x = this._animation.x - this._animation.currentBitmapPositon.x;
               }
            }
            else
            {
               this._role.currentPosition.x = this._animation.x;
            }
            this._role.currentPosition.y = this._animation.y;
         }
         RenderManager.instance.removeFromRenderList(this);
         if(this._animation.parent)
         {
            this._container.removeChild(this._animation);
         }
         this._animation.removeEventListener(this._animation.EVENT_END,this.onAnimationEnd);
         this._animation.removeEventListener(this._animation.EVENT_PRE_END,this.onAnimationPreEnd);
         this.removeBuff();
         if(this._role)
         {
            RenderManager.instance.resumeRoleAction(this._role.uid);
         }
         this.dispose();
         this.dispatchCompleteEvent();
      }
      
      private function onAnimationPreEnd(param1:Event) : void
      {
         if(this._addBuff && this._buffAddTime == 1)
         {
            this.addBuffAnimation();
         }
         param1.stopImmediatePropagation();
         this._animation.removeEventListener(this._animation.EVENT_PRE_END,this.onAnimationEnd);
         this.dispatchPreCompleteEvent();
      }
      
      public function get animationNames() : String
      {
         return this._animationName;
      }
      
      override public function dispose() : void
      {
         this._disposed = true;
         RenderManager.instance.removeFromRenderList(this);
         super.dispose();
         this._role = null;
         this._container = null;
         this._underAtt = null;
         if(this._animation)
         {
            if(this._animation.parent)
            {
               this._animation.parent.removeChild(this._animation);
            }
            this._animation.removeEventListener(this._animation.EVENT_END,this.onAnimationEnd);
            this._animation.removeEventListener(this._animation.EVENT_PRE_END,this.onAnimationPreEnd);
            this._animation.dispose();
            this._animation = null;
         }
         this._container = null;
         this._moveList = null;
         if(!this._dispatchEnd)
         {
            this.dispatchCompleteEvent();
         }
      }
      
      override public function upDate() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         if(!this._disposed)
         {
            if(this._animation)
            {
               this._animation.upDate();
            }
            if(this._moveList)
            {
               _loc1_ = this._moveList.length;
               _loc2_ = 0;
               while(_loc2_ < _loc1_)
               {
                  this._moveList[_loc2_].upDate();
                  _loc2_++;
               }
            }
         }
         else
         {
            RenderManager.instance.removeFromRenderList(this);
         }
      }
   }
}

