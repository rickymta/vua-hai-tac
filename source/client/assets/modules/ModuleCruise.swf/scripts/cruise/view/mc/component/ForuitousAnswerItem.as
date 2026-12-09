package cruise.view.mc.component
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class ForuitousAnswerItem extends Sprite
   {
      
      private var _id:int;
      
      public function ForuitousAnswerItem(param1:int, param2:String)
      {
         super();
         this._id = param1;
         var _loc3_:UISkin = UIManager.getUISkin("arrow_radio");
         _loc3_.y = 2;
         this.addChild(_loc3_);
         var _loc4_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc4_.underline = true;
         var _loc5_:Label = new Label(param2,_loc4_);
         _loc5_.x = 20;
         this.addChild(_loc5_);
         this.mouseChildren = false;
         this.buttonMode = true;
      }
      
      public function get id() : int
      {
         return this._id;
      }
   }
}

