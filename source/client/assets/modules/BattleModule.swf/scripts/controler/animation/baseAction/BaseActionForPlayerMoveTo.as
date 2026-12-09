package controler.animation.baseAction
{
   import controler.animation.control.MoveAction;
   import display.AbBaseRenderItem;
   import display.Buff;
   import display.PlayerRole;
   import display.RenderManager;
   import display.grid.Parallelogram;
   import flash.display.Sprite;
   import flash.geom.Point;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.TransFormToolOfBattleNineGrid;
   
   public final class BaseActionForPlayerMoveTo extends BaseAction
   {
      
      private var _container:Sprite;
      
      private var _animation:AbBaseRenderItem;
      
      private var _moveControler:MoveAction;
      
      private var _moveList:Vector.<AbBaseRenderItem>;
      
      private var _uid:uint;
      
      private var _startPara:Parallelogram;
      
      private var _endPara:Parallelogram;
      
      private var _needFlop:Boolean;
      
      private var _playerUI:PlayerRole;
      
      public function BaseActionForPlayerMoveTo(param1:uint, param2:Parallelogram, param3:Parallelogram, param4:Boolean = false)
      {
         super();
         this._uid = param1;
         this._startPara = param2;
         this._endPara = param3;
         this._needFlop = param4;
      }
      
      override public function start() : void
      {
         var _loc2_:String = null;
         var _loc3_:Point = null;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         if(Boolean(_loc1_) && Boolean(_loc1_.playerUI))
         {
            this._playerUI = _loc1_.playerUI;
            _loc2_ = SourceManager.instance.getRoleMoveActionName(_loc1_.playerUI.roleType);
            this._animation = SourceManager.instance.getRenderItem(_loc2_);
            this._animation.loop = true;
            if(_loc1_.postion.needFlop)
            {
               TransFormToolOfBattleNineGrid.flop(this._animation);
            }
            this._container = SourceManager.instance.warLayer;
            if(this._container.numChildren > this._animationDeep + 1)
            {
               this._container.addChildAt(this._animation,this._animationDeep + 1);
            }
            else
            {
               this._container.addChild(this._animation);
            }
            this._animation.x = this._startPara.centerPoint.x;
            this._animation.y = this._startPara.centerPoint.y;
            this._moveList = new Vector.<AbBaseRenderItem>();
            this._moveList.push(this._animation);
            this.iniBuff();
            if(this._startPara.teamid != this._endPara.teamid)
            {
               _loc3_ = this._endPara.centerPoint.clone();
            }
            else
            {
               _loc3_ = this._endPara.OpsiteTeamCenterPotion;
            }
            this._moveControler = new MoveAction(this._startPara.centerPoint,_loc3_,this._moveList,this._needFlop,this.onAnimationEnd);
            RenderManager.instance.addToRenderList(this);
         }
         else
         {
            this.dispatchCompleteEvent();
         }
      }
      
      override public function upDate() : void
      {
         this._moveControler && this._moveControler.upDate();
      }
      
      private function iniBuff() : void
      {
         var _loc2_:PlayerRole = null;
         var _loc3_:Vector.<Buff> = null;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         if(Boolean(_loc1_) && Boolean(_loc1_.playerUI))
         {
            _loc2_ = _loc1_.playerUI;
            _loc3_ = _loc2_.buffList;
            if(Boolean(_loc3_) && _loc3_.length > 0)
            {
               _loc2_.removeALlBuffUI();
               _loc4_ = _loc2_.buffList.length;
               _loc5_ = 0;
               while(_loc5_ < _loc4_)
               {
                  this._container.addChild(_loc3_[_loc5_]);
                  _loc3_[_loc5_].x = this._startPara.centerPoint.x;
                  _loc3_[_loc5_].y = this._startPara.centerPoint.y + _loc3_[_loc5_].y;
                  this._moveList.push(_loc3_[_loc5_] as AbBaseRenderItem);
                  _loc5_++;
               }
            }
         }
      }
      
      private function onAnimationEnd() : void
      {
         var _loc2_:PlayerRole = null;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         if(Boolean(_loc1_) && Boolean(_loc1_.playerUI))
         {
            _loc2_ = _loc1_.playerUI;
            if(Boolean(_loc2_.buffList) && _loc2_.buffList.length > 0)
            {
               _loc2_.removeALlBuffUI();
               _loc2_.addAllBuffUI();
            }
            if(this._startPara.teamid != this._endPara.teamid)
            {
               _loc2_.currentPosition.x = this._endPara.centerPoint.x;
               _loc2_.currentPosition.y = this._endPara.centerPoint.y;
            }
            else
            {
               _loc2_.currentPosition.x = this._endPara.OpsiteTeamCenterPotion.x;
               _loc2_.currentPosition.y = this._endPara.OpsiteTeamCenterPotion.y;
            }
         }
         RenderManager.instance.removeFromRenderList(this);
         this._animation.dispose();
         this._container.removeChild(this._animation);
         this._moveControler.dispose();
         this.dispatchCompleteEvent();
      }
      
      override public function dispose() : void
      {
         if(this._animation)
         {
            if(this._animation.parent)
            {
               this._animation.parent.removeChild(this._animation);
            }
            this._animation.dispose();
            this._animation = null;
         }
         this._playerUI = null;
         this._container = null;
         if(this._moveControler)
         {
            this._moveControler.dispose();
            this._moveControler = null;
         }
         super.dispose();
         this._moveList = null;
      }
   }
}

