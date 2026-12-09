package game.drag
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   
   public class DragSprite extends Sprite
   {
      
      private var _sourceSp:ICanDragable;
      
      private var _data:Object;
      
      public function DragSprite()
      {
         super();
      }
      
      public function set data(param1:Object) : void
      {
         this._data = param1;
      }
      
      public function get data() : Object
      {
         return this._data;
      }
      
      public function get sourceSp() : ICanDragable
      {
         return this._sourceSp;
      }
      
      public function set sourceSp(param1:ICanDragable) : void
      {
         this._sourceSp = param1;
         this.data = param1 && param1.getData();
      }
      
      public function dragOver() : void
      {
         TweenLite.to(this,0.5,{
            "scaleX":0,
            "scaleY":0,
            "onComplete":this.deleteDragItem
         });
      }
      
      private function deleteDragItem() : void
      {
         this.sourceSp = null;
         parent && parent.removeChild(this);
      }
   }
}

