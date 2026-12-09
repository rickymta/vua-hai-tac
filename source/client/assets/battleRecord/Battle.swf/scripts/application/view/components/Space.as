package application.view.components
{
   import display.grid.Parallelogram;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class Space extends Sprite
   {
      
      private var _para:Parallelogram;
      
      public function Space()
      {
         super();
      }
      
      public function get para() : Parallelogram
      {
         return this._para;
      }
      
      public function set para(param1:Parallelogram) : void
      {
         this._para = param1;
         this.graphics.beginFill(255,0.5);
         this.graphics.lineStyle(1,65280,0.5);
         var _loc2_:Vector.<Point> = param1.drawingLinePointList;
         this.graphics.moveTo(_loc2_[0].x,_loc2_[0].y);
         this.graphics.lineTo(_loc2_[1].x,_loc2_[1].y);
         this.graphics.lineTo(_loc2_[2].x,_loc2_[2].y);
         this.graphics.lineTo(_loc2_[3].x,_loc2_[3].y);
         this.graphics.lineTo(_loc2_[0].x,_loc2_[0].y);
         this.graphics.endFill();
         this.graphics.moveTo(0,0);
         this.graphics.beginFill(16777215);
         this.graphics.drawRect(param1.centerPoint.x,param1.centerPoint.y,1,1);
         this.graphics.endFill();
      }
      
      public function mouseOver() : void
      {
         this.graphics.clear();
         this.graphics.beginFill(16777215,0.5);
         this.graphics.lineStyle(1,16776960,0.5);
         var _loc1_:Vector.<Point> = this._para.drawingLinePointList;
         this.graphics.moveTo(_loc1_[0].x,_loc1_[0].y);
         this.graphics.lineTo(_loc1_[1].x,_loc1_[1].y);
         this.graphics.lineTo(_loc1_[2].x,_loc1_[2].y);
         this.graphics.lineTo(_loc1_[3].x,_loc1_[3].y);
         this.graphics.lineTo(_loc1_[0].x,_loc1_[0].y);
         this.graphics.endFill();
         this.graphics.moveTo(0,0);
         this.graphics.beginFill(16777215);
         this.graphics.drawRect(this._para.centerPoint.x,this._para.centerPoint.y,1,1);
         this.graphics.endFill();
      }
      
      public function mouseUP() : void
      {
         this.graphics.clear();
         this.graphics.beginFill(255,0.5);
         this.graphics.lineStyle(1,65280,0.5);
         var _loc1_:Vector.<Point> = this._para.drawingLinePointList;
         this.graphics.moveTo(_loc1_[0].x,_loc1_[0].y);
         this.graphics.lineTo(_loc1_[1].x,_loc1_[1].y);
         this.graphics.lineTo(_loc1_[2].x,_loc1_[2].y);
         this.graphics.lineTo(_loc1_[3].x,_loc1_[3].y);
         this.graphics.lineTo(_loc1_[0].x,_loc1_[0].y);
         this.graphics.endFill();
         this.graphics.moveTo(0,0);
         this.graphics.beginFill(16777215);
         this.graphics.drawRect(this._para.centerPoint.x,this._para.centerPoint.y,1,1);
         this.graphics.endFill();
      }
      
      public function mouseDown() : void
      {
         this.graphics.clear();
         this.graphics.beginFill(16711680,0.5);
         this.graphics.lineStyle(1,65280,0.5);
         var _loc1_:Vector.<Point> = this._para.drawingLinePointList;
         this.graphics.moveTo(_loc1_[0].x,_loc1_[0].y);
         this.graphics.lineTo(_loc1_[1].x,_loc1_[1].y);
         this.graphics.lineTo(_loc1_[2].x,_loc1_[2].y);
         this.graphics.lineTo(_loc1_[3].x,_loc1_[3].y);
         this.graphics.lineTo(_loc1_[0].x,_loc1_[0].y);
         this.graphics.endFill();
         this.graphics.moveTo(0,0);
         this.graphics.beginFill(16777215);
         this.graphics.drawRect(this._para.centerPoint.x,this._para.centerPoint.y,1,1);
         this.graphics.endFill();
      }
      
      public function dispos() : void
      {
         this._para && (this._para = null);
      }
   }
}

