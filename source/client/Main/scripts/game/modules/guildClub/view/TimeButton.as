package game.modules.guildClub.view
{
   import flash.text.TextFormat;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TimeButton extends UISprite
   {
      
      public var times:Number;
      
      public var lbl:Label;
      
      public function TimeButton()
      {
         super();
      }
      
      public function setTime(param1:Number) : void
      {
         this.times = param1;
         var _loc2_:Date = new Date();
         _loc2_.time = this.times;
         var _loc3_:String = _loc2_.hours.toString();
         if(_loc3_.length < 2)
         {
            _loc3_ = "0" + _loc3_;
         }
         var _loc4_:String = _loc2_.minutes.toString();
         if(_loc4_.length < 2)
         {
            _loc4_ = "0" + _loc4_;
         }
         this.lbl = new Label(_loc3_ + ":" + _loc4_,new TextFormat("Verdana",12,16759090,null,null,true));
         addChild(this.lbl);
      }
   }
}

