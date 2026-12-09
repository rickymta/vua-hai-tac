package train.map.player
{
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import train.SceneVars;
   import train.com.extra.MapUtil;
   import train.map.IThing;
   import train.map.astarHelp.Node;
   import train.map.com.HeadPane;
   import train.map.sort.SortSprite;
   
   public class BaseRole extends SortSprite implements IThing
   {
      
      public static var helpNp:Point = new Point();
      
      protected var headTag:HeadPane;
      
      public var typeid:int;
      
      protected var isLoading:Boolean;
      
      protected var loadingBmp:Bitmap;
      
      public var canHide:Boolean = true;
      
      private var _inView:Boolean;
      
      protected const defaultHeadX:int = 15;
      
      public function BaseRole()
      {
         super();
         this.headTag = new HeadPane();
         this.addChild(this.headTag);
      }
      
      public function get head() : HeadPane
      {
         return this.headTag;
      }
      
      public function get allowHide() : Boolean
      {
         return this.canHide;
      }
      
      public function showLoading() : void
      {
         if(this.isLoading)
         {
            return;
         }
         this.isLoading = true;
         this.loadingBmp = this.getLoading();
         var _loc1_:DisplayObjectContainer = this.getLoadingContainer();
         if(Boolean(this.loadingBmp) && Boolean(_loc1_))
         {
            _loc1_.addChild(this.loadingBmp);
            this.loadingBmp.x = -this.loadingBmp.width >> 1;
            this.loadingBmp.y = -this.loadingBmp.height + 2;
         }
      }
      
      public function hideLoading() : void
      {
         if(!this.loadingBmp)
         {
            return;
         }
         this.isLoading = false;
         this.loadingBmp.bitmapData = null;
         this.loadingBmp.parent && this.loadingBmp.parent.removeChild(this.loadingBmp);
         this.loadingBmp = null;
      }
      
      protected function getLoadingContainer() : DisplayObjectContainer
      {
         return null;
      }
      
      protected function getLoading() : Bitmap
      {
         return null;
      }
      
      public function setHead(param1:String, param2:String = null, param3:int = 0, param4:int = 0, param5:int = 0) : void
      {
         this.headTag.setData(param1,param2,param3,param4,param5);
         this.headTag.x = this.defaultHeadX;
      }
      
      public function hoverTest() : Boolean
      {
         return false;
      }
      
      public function mouseOverHandler() : void
      {
      }
      
      public function mouseOutHandler() : void
      {
      }
      
      public function mouseClickHandler() : void
      {
      }
      
      public function set inView(param1:Boolean) : void
      {
         if(this._inView == param1)
         {
            return;
         }
         this._inView = param1;
         if(param1)
         {
            SceneVars.scene.addSort(this);
         }
         else
         {
            SceneVars.scene.delSort(this);
         }
      }
      
      public function get inView() : Boolean
      {
         return this._inView;
      }
      
      public function dispose() : void
      {
      }
      
      override protected function depthChange() : void
      {
         this.inx = this.ty * 100 + showInx;
         if(this is MyRole || this is OthRole)
         {
            // VHT: characters (me, other players, monsters) always draw above pets, spirits, NPCs and teleports.
            this.inx += 100000000;
         }
         if(this._inView)
         {
            SceneVars.scene.addDepthChange(this);
         }
      }
      
      public function flyTo(param1:int, param2:int) : void
      {
         var _loc3_:Point = MapUtil.os_tileToAbs(param1,param2,helpNp);
         this.x = _loc3_.x;
         this.y = _loc3_.y;
         this.resetTilePos(param1,param2);
      }
      
      public function get walkEndNode() : Node
      {
         return null;
      }
   }
}

