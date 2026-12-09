package strengthen.mc
{
   import flash.text.TextField;
   import formation.ListBox;
   import mmo.ui.control.UISprite;
   import strengthen.PageNavigator;
   import strengthen.Slot;
   import strengthen.anniu;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol30")]
   public dynamic class SailBoatStrengthenMC extends UISprite
   {
      
      public var stuff:Slot;
      
      public var txt_costBelly:TextField;
      
      public var txt_notice:TextField;
      
      public var listContainer:ListBox;
      
      public var list_title:TextField;
      
      public var left_txt:TextField;
      
      public var label_costBelly:TextField;
      
      public var title:TextField;
      
      public var btn_strengthen:anniu;
      
      public var equip:Slot;
      
      public var pageNavigator_btn:PageNavigator;
      
      public function SailBoatStrengthenMC()
      {
         super();
      }
   }
}

