package mmo.utils.dataLoader.model
{
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import game.manager.AssetManager;
   
   public class FixBitmapData
   {
      
      public var ox:int;
      
      public var fx:int;
      
      public var fy:int;
      
      public var key:String;
      
      public var hasReverse:Boolean;
      
      public var sourceData:FixBitmapData;
      
      private var _data:BitmapData;
      
      public function FixBitmapData()
      {
         super();
      }
      
      public function get data() : BitmapData
      {
         var _loc1_:BitmapData = null;
         if(!this._data)
         {
            if(this.hasReverse)
            {
               this._data = this.sourceData.data;
               _loc1_ = new BitmapData(this._data.width,this._data.height,true,0);
               _loc1_.draw(this._data,new Matrix(-1,0,0,1,this._data.width));
               this._data = _loc1_;
               this.fx = (this._data.width - this.ox * -1) * -1;
            }
            else
            {
               this._data = AssetManager.getImgData(this.key);
            }
         }
         return this._data;
      }
      
      public function dipose() : void
      {
         if(this._data)
         {
            this._data.dispose();
         }
         this._data = null;
      }
   }
}

