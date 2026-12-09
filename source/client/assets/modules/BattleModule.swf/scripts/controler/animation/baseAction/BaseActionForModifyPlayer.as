package controler.animation.baseAction
{
   import display.PlayerRole;
   import display.RenderManager;
   import flash.display.DisplayObjectContainer;
   import model.PlayerListModel;
   import model.PlayerModel;
   
   public class BaseActionForModifyPlayer extends BaseAction
   {
      
      private var _target:PlayerRole;
      
      private var _isAddToStage:Boolean;
      
      private var _container:DisplayObjectContainer;
      
      public function BaseActionForModifyPlayer(param1:uint, param2:Boolean, param3:DisplayObjectContainer = null)
      {
         super();
         var _loc4_:PlayerModel = PlayerListModel.instance.indexPlayer(param1);
         if(_loc4_)
         {
            this._target = _loc4_.playerUI;
         }
         this._isAddToStage = param2;
         this._container = param3;
      }
      
      override public function start() : void
      {
         var _loc2_:Vector.<PlayerModel> = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:PlayerRole = null;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._target.uid);
         if(!this._target)
         {
            this.dispatchCompleteEvent();
            return;
         }
         if(!this._isAddToStage)
         {
            this._target.visible = false;
            RenderManager.instance.removeFromRenderList(this._target);
         }
         else if(Boolean(this._container) && Boolean(this._target) && (_loc1_ == null || !_loc1_.isDead))
         {
            this._target.visible = true;
            if(!RenderManager.instance.hasRenderItem(this._target))
            {
               RenderManager.instance.addToRenderList(this._target);
               refreshDeep();
               this._container.addChild(this._target);
               _loc2_ = PlayerListModel.instance.playerList;
               _loc3_ = _loc2_.length;
               _loc2_.sort(this.sortFunction);
               _loc4_ = 0;
               while(_loc4_ < _loc3_)
               {
                  _loc5_ = _loc2_[_loc4_].playerUI;
                  if(_loc5_.parent)
                  {
                     this._container.addChild(_loc5_);
                  }
                  _loc4_++;
               }
            }
         }
         this._target = null;
         this._container = null;
         this.dispatchCompleteEvent();
      }
      
      private function sortFunction(param1:PlayerModel, param2:PlayerModel) : int
      {
         if(param1.playerUI.position.deep >= param2.playerUI.position.deep)
         {
            return -1;
         }
         return 1;
      }
   }
}

