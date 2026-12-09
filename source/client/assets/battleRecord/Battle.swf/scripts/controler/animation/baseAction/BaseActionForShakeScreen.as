package controler.animation.baseAction
{
   import display.RenderManager;
   import flash.display.DisplayObject;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Point;
   import sourceManager.SourceManager;
   
   public class BaseActionForShakeScreen extends BaseAction
   {
      
      private var _dxdy:Array = [[0,2],[0,-2],[0,8],[0,-8],[0,2],[0,0]];
      
      private var _container:DisplayObject;
      
      private var _postion:Point;
      
      private var _isStage:Boolean;
      
      private var _changeColor:Boolean;
      
      private var _bigShake:Boolean;
      
      public function BaseActionForShakeScreen(param1:DisplayObject, param2:Boolean = false, param3:Boolean = true, param4:Boolean = false)
      {
         super();
         this._container = param1;
         this._isStage = param3;
         this._changeColor = param2;
         this._bigShake = param4;
         if(this._bigShake)
         {
            this._dxdy = [[0,4],[0,-4],[0,15],[0,-15],[0,4],[0,0]];
         }
      }
      
      public function get dxdy() : Array
      {
         return this._dxdy;
      }
      
      public function set dxdy(param1:Array) : void
      {
         this._dxdy = param1;
      }
      
      override public function start() : void
      {
         RenderManager.instance.addToRenderList(this);
         this._postion = new Point(0,0);
         this._changeColor = false;
         if(this._changeColor)
         {
            SourceManager.instance.warLayer.filters = [new ColorMatrixFilter(new Array(-1,0,0,0,255,0,-1,0,0,255,0,0,-1,0,255,0,0,0,1,0))];
            if(SourceManager.instance.backGroundCanvas)
            {
               SourceManager.instance.backGroundCanvas.filters = [new ColorMatrixFilter(new Array(-1,0,0,0,255,0,-1,0,0,255,0,0,-1,0,255,0,0,0,1,0))];
            }
         }
      }
      
      override public function upDate() : void
      {
         if(Boolean(this._container) && this._dxdy.length > 0)
         {
            if(this._isStage)
            {
               this._container.x = this._dxdy[0][0];
               this._container.y = this._dxdy[0][1];
            }
            else
            {
               !this._postion && (this._postion = new Point(this._container.x,this._container.y));
               this._container.x = this._postion.x + this._dxdy[0][0];
               this._container.y = this._postion.y + this._dxdy[0][1];
            }
            this._dxdy.splice(0,1);
         }
         else
         {
            if(this._container)
            {
               this._container.x = 0;
               this._container.y = 0;
               this._container = null;
            }
            RenderManager.instance.removeFromRenderList(this);
            SourceManager.instance.warLayer.filters = [];
            if(SourceManager.instance.backGroundCanvas)
            {
               SourceManager.instance.backGroundCanvas.filters = [];
            }
            this.dispatchCompleteEvent();
         }
      }
      
      override public function dispose() : void
      {
         this._container = null;
         super.dispose();
      }
   }
}

