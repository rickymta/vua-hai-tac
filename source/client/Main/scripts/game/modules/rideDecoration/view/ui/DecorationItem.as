package game.modules.rideDecoration.view.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DecorationItem extends UISprite
   {
      
      public static const CHANGENUM:String = "CHANGENUM";
      
      public var sp:UISprite;
      
      public var lock:UISkin;
      
      public var unlock:UISkin;
      
      public var naetureTxt:Label;
      
      public var _itemData:Object;
      
      public var starNum:Label;
      
      public function DecorationItem(param1:Boolean)
      {
         super();
         var _loc2_:UISkin = UIManager.getUISkin("text_bg_11");
         this.addChild(_loc2_);
         if(param1)
         {
            _loc2_.setSize(154,23);
         }
         else
         {
            _loc2_.x = 10;
            _loc2_.setSize(144,23);
         }
         this.sp = new UISprite();
         this.sp.visible = param1;
         this.sp.x = 3;
         this.addChild(this.sp);
         this.lock = UIManager.getUISkin("nature_lock");
         this.lock.visible = false;
         this.sp.addChild(this.lock);
         this.unlock = UIManager.getUISkin("nature_unlock");
         this.sp.addChild(this.unlock);
         this.naetureTxt = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.naetureTxt.x = 20;
         this.naetureTxt.y = 2;
         this.addChild(this.naetureTxt);
         this.starNum = new Label("",TextFormatLib.format_0xDE23AA_12px,[FilterLib.glow_0x272727]);
         this.starNum.x = 120;
         this.starNum.y = 2;
         this.addChild(this.starNum);
         this.sp.addEventListener(MouseEvent.CLICK,this.spHandler);
      }
      
      public static function check(param1:int) : int
      {
         if(param1 > 0 && param1 < 4)
         {
            return 2;
         }
         if(param1 > 3 && param1 < 6)
         {
            return 3;
         }
         if(param1 > 5 && param1 < 8)
         {
            return 4;
         }
         if(param1 > 7 && param1 < 10)
         {
            return 5;
         }
         if(param1 > 9 && param1 < 12)
         {
            return 6;
         }
         return 7;
      }
      
      private function spHandler(param1:MouseEvent) : void
      {
         if(this.lock.visible)
         {
            this.lock.visible = false;
            this.unlock.visible = true;
         }
         else
         {
            this.lock.visible = true;
            this.unlock.visible = false;
         }
         dispatchEvent(new Event(CHANGENUM));
      }
      
      public function setData(param1:Object, param2:Array = null) : void
      {
         var i:int = 0;
         var num:int = 0;
         var color:uint = 0;
         var xml:XML = null;
         var attr:int = 0;
         var str:String = null;
         var strArr:Array = null;
         var affix:IAffix = null;
         var data:Object = param1;
         var arr:Array = param2;
         if(Boolean(arr) && arr.length != 0)
         {
            i = 0;
            while(i < arr.length)
            {
               if(arr[i] == data.id)
               {
                  this.lock.visible = true;
                  this.unlock.visible = false;
               }
               i++;
            }
         }
         if(data)
         {
            num = check(data.star);
            color = ItemQualityInfo.getQualityColor(num);
            this._itemData = data;
            xml = XmlManager.getXml("HorseDecorationStar").elements().(@id == data.id)[0];
            attr = int(xml.@affixid);
            str = "value" + data.star;
            strArr = String(xml.attribute(str)).split("|");
            affix = AffixManager.creatAffix(attr,strArr[0]);
            this.naetureTxt.text = affix.print();
            this.naetureTxt.textColor = color;
            this.starNum.text = StringUtil.substitute(Globalization.getString("refine.2"),data.star);
            this.starNum.textColor = color;
         }
         else
         {
            this.naetureTxt.text = Globalization.getString("houseDecoration.2");
            this.starNum.text = "";
         }
      }
   }
}

