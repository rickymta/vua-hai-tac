package union.view.component
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class UnionItem extends UISprite
   {
      
      private var unionNameTF:Label;
      
      public var unionID:int;
      
      public var unionName:String;
      
      public var emblem:Emblem;
      
      private var applyed:UISkin;
      
      private var bitmapfilter:Array = [];
      
      private var url:String;
      
      public var isApply:Boolean;
      
      public function UnionItem()
      {
         super();
         this.buttonMode = true;
         this.emblem = new Emblem();
         this.emblem.x = 16;
         addChild(this.emblem);
         this.unionNameTF = new Label("",TextFormatLib.format_0xffb932_12px_center,[FilterLib.glow_0x272727],false);
         this.unionNameTF.x = 0;
         this.unionNameTF.y = 73;
         this.unionNameTF.width = 100;
         this.unionNameTF.height = 20;
         this.addChild(this.unionNameTF);
         this.applyed = UIManager.getUISkin("applyed");
         this.applyed.x = 45;
         this.addChild(this.applyed);
      }
      
      public function setFilter(param1:Array = null) : void
      {
         if(param1 != null)
         {
            this.emblem.selected = true;
         }
         else
         {
            this.emblem.selected = false;
         }
      }
      
      public function setUnionValues(param1:String, param2:String, param3:String, param4:int, param5:Boolean) : void
      {
         this.unionNameTF.htmlText = param2;
         this.emblem.setContent(param3);
         this.unionID = param4;
         this.unionName = param2;
         this.applyed.visible = param5;
         this.isApply = param5;
      }
   }
}

