package strengthen.mc
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import mmo.ui.control.UISprite;
   import strengthen.Slot;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol13")]
   public dynamic class SailBoatMC extends UISprite
   {
      
      public var label_gun:TextField;
      
      public var slot_bow:Slot;
      
      public var slot_deck:Slot;
      
      public var slot_sailing:Slot;
      
      public var label_deck:TextField;
      
      public var bg:MovieClip;
      
      public var slot_ship:Slot;
      
      public var label_sailing:TextField;
      
      public var title:TextField;
      
      public var slot_gun:Slot;
      
      public var label_bow:TextField;
      
      public var label_ship:TextField;
      
      public function SailBoatMC()
      {
         super();
      }
   }
}

