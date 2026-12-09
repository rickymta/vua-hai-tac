package union.view.component
{
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.SlotTemplete;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class UnionShopShowItem extends UISprite
   {
      
      private var bg:UISkin;
      
      private var lineSkin:UISkin;
      
      private var itemNameLb:Label;
      
      private var openLb:Label;
      
      private var itemSolt:UnionShopIcon;
      
      public function UnionShopShowItem()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.bg = UIManager.getUISkin("unionShopCompLittleBg");
         this.bg.width = 95;
         this.bg.height = 110;
         addChild(this.bg);
         this.itemSolt = new UnionShopIcon();
         this.itemSolt.x = 20;
         this.itemSolt.y = 8;
         addChild(this.itemSolt);
         this.itemNameLb = new Label("",TextFormatLib.format_0xffed89_12px,null,false);
         var _loc1_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc1_.align = TextFieldAutoSize.CENTER;
         this.itemNameLb.defaultTextFormat = _loc1_;
         this.itemNameLb.x = 5;
         this.itemNameLb.y = 60;
         this.itemNameLb.width = 90;
         this.itemNameLb.height = 25;
         addChild(this.itemNameLb);
         this.lineSkin = UIManager.getUISkin("line2");
         this.lineSkin.width = 90;
         this.lineSkin.x = 1;
         this.lineSkin.y = 80;
         addChild(this.lineSkin);
         this.openLb = new Label("",TextFormatLib.format_0xffb932_12px);
         this.openLb.x = 21;
         this.openLb.y = 87;
         addChild(this.openLb);
      }
      
      public function setInfo(param1:int, param2:int) : void
      {
         var _loc4_:String = null;
         var _loc3_:int = param1 + 1;
         this.openLb.text = StringUtil.substitute(Globalization.getString("unionShop.4"),_loc3_);
         var _loc5_:* = ItemManager.getInstance().getItemTemplate(String(param2));
         var _loc6_:SlotTemplete = new SlotTemplete();
         _loc6_.tempID = param2;
         this.itemSolt.setItem(_loc6_,false,false,false,false);
         switch(_loc5_.quality)
         {
            case 1:
               _loc4_ = MessageReceive.addColorId(_loc5_.name,MessageReceive.parseColor(ColorLib.white));
               break;
            case 2:
               _loc4_ = MessageReceive.addColorId(_loc5_.name,MessageReceive.parseColor(45056));
               break;
            case 3:
               _loc4_ = MessageReceive.addColorId(_loc5_.name,MessageReceive.parseColor(43263));
               break;
            case 4:
               _loc4_ = MessageReceive.addColorId(_loc5_.name,MessageReceive.parseColor(ColorLib.orange));
               break;
            case 5:
               _loc4_ = MessageReceive.addColorId(_loc5_.name,MessageReceive.parseColor(12255232));
               break;
            case 6:
               _loc4_ = MessageReceive.addColorId(_loc5_.name,MessageReceive.parseColor(16515327));
               break;
            case 7:
               _loc4_ = MessageReceive.addColorId(_loc5_.name,MessageReceive.parseColor(16739584));
         }
         this.itemNameLb.htmlText = _loc4_;
      }
   }
}

