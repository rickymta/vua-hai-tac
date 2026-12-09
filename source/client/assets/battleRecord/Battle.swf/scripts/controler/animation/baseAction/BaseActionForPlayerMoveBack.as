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
   
   public class BaseActionForPlayerMoveBack extends BaseAction
   {
      
      private var _container:Sprite;
      
      private var animation:AbBaseRenderItem;
      
      private var moveControler:MoveAction;
      
      private var _moveList:Vector.<AbBaseRenderItem>;
      
      private var _uid:uint;
      
      private var _startPara:Parallelogram;
      
      private var _endPara:Parallelogram;
      
      private var _playerUI:PlayerRole;
      
      private const WALK_TAG:String = "jump";
      
      public function BaseActionForPlayerMoveBack(param1:uint, param2:Parallelogram, param3:Parallelogram)
      {
         super();
         this._uid = param1;
         this._startPara = param2;
         this._endPara = param3;
      }
      
      override public function start() : void
      {
         var _loc3_:Point = null;
         var _loc4_:uint = 0;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         var _loc2_:String = SourceManager.instance.getRoleMoveActionName(_loc1_.playerUI.roleType);
         if(Boolean(_loc1_ && _loc1_.playerUI) && Boolean(_loc2_) && _loc2_ != "")
         {
            this.animation = SourceManager.instance.getRenderItem(_loc2_);
            this.animation.loop = true;
            this._playerUI = _loc1_.playerUI;
            this._container = SourceManager.instance.warLayer;
            if(this._playerUI)
            {
               _loc3_ = this._playerUI.currentPosition.clone();
            }
            else
            {
               _loc3_ = this._startPara.centerPoint;
            }
            this.animation.x = _loc3_.x;
            this.animation.y = _loc3_.y;
            if(this.deepStart > 0)
            {
               _loc4_ = this.deepStart + RenderManager.instance.getSameLineAnmiationNumber(this.yIndex);
               if(this._container.numChildren - 1 >= _loc4_)
               {
                  this._container.addChildAt(this.animation,_loc4_);
               }
               else
               {
                  this._container.addChild(this.animation);
               }
            }
            else
            {
               this._container.addChild(this.animation);
            }
            this._moveList = new Vector.<AbBaseRenderItem>();
            this._moveList.push(this.animation);
            this.iniBuff();
            this.moveControler = new MoveAction(_loc3_,this._endPara.centerPoint,this._moveList,_loc1_.postion.needFlop,this.onAnimationEnd);
            RenderManager.instance.addToRenderList(this);
         }
         else
         {
            this.dispatchCompleteEvent();
         }
      }
      
      override public function upDate() : void
      {
         this.moveControler && this.moveControler.upDate();
      }
      
      private function iniBuff() : void
      {
         var _loc3_:PlayerRole = null;
         var _loc4_:Vector.<Buff> = null;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         var _loc2_:Point = this._startPara.centerPoint;
         if(Boolean(_loc1_) && Boolean(_loc1_.playerUI))
         {
            _loc3_ = _loc1_.playerUI;
            _loc4_ = _loc3_.buffList;
            if((Boolean(_loc4_)) && _loc4_.length > 0)
            {
               _loc3_.removeALlBuffUI();
               _loc5_ = _loc3_.buffList.length;
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  this._container.addChild(_loc4_[_loc6_]);
                  _loc4_[_loc6_].x = this._playerUI.currentPosition.x;
                  _loc4_[_loc6_].y = this._startPara.yIndex + _loc4_[_loc6_].y;
                  this._moveList.push(_loc4_[_loc6_] as AbBaseRenderItem);
                  _loc6_++;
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
            _loc2_.currentPosition.x = this._endPara.centerPoint.x;
            _loc2_.currentPosition.y = this._endPara.centerPoint.y;
         }
         RenderManager.instance.removeFromRenderList(this);
         this.animation.dispose();
         this._container.removeChild(this.animation);
         this.moveControler.dispose();
         this.dispatchCompleteEvent();
      }
      
      override public function dispose() : void
      {
         if(this.animation)
         {
            if(this.animation.parent)
            {
               this.animation.parent.removeChild(this.animation);
            }
            this.animation.dispose();
            this.animation = null;
         }
         this._playerUI = null;
         this._container = null;
         if(this.moveControler)
         {
            this.moveControler.dispose();
            this.moveControler = null;
         }
         this._moveList = null;
         super.dispose();
      }
   }
}

