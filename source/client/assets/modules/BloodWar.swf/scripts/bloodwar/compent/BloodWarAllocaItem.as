package bloodwar.compent
{
   import bloodwar.event.BloodWarEvent;
   import bloodwar.proxy.BloodWarProxy;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.movieclip.LoopTimeMovieClip;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.facade.Facade;
   import util.Globalization;
   
   public class BloodWarAllocaItem extends UISprite
   {
      
      private static const langArr1:Array = [Globalization.getString("bloodwar.40"),Globalization.getString("bloodwar.41"),Globalization.getString("bloodwar.42"),Globalization.getString("bloodwar.43")];
      
      private static const langArr2:Array = [Globalization.getString("bloodwar.44"),Globalization.getString("bloodwar.45"),Globalization.getString("bloodwar.46"),Globalization.getString("bloodwar.47")];
      
      private static const langArr3:Array = [Globalization.getString("bloodwar.22"),Globalization.getString("bloodwar.23"),Globalization.getString("bloodwar.24"),Globalization.getString("bloodwar.25")];
      
      private var index:int;
      
      private var data:Object;
      
      private var label1:Label;
      
      private var bg:UISkin;
      
      private var label2:Label;
      
      private var label3:Label;
      
      private var btn:Button;
      
      private var label4:Label;
      
      private var starIcon:UISkin;
      
      private var viewType:int;
      
      private var effect:LoopTimeMovieClip;
      
      public function BloodWarAllocaItem()
      {
         super();
         addChild(this.label1 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.label1.x = 55;
         this.label1.y = 0;
         this.label1.autoSize = TextFieldAutoSize.CENTER;
         addChild(this.bg = UIManager.getUISkin("black_bg3"));
         this.bg.setSize(110,112);
         this.bg.x = 0;
         this.bg.y = 20;
         addChild(this.label2 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.label2.x = 10;
         this.label2.y = 40;
         addChild(this.label3 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.label3.x = this.label2.x;
         this.label3.y = this.label2.y + 20;
         addChild(this.starIcon = UIManager.getUISkin("BloodWarIcon10"));
         this.starIcon.x = this.label3.x + 35;
         this.starIcon.y = this.label3.y;
         addChild(this.label4 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.label4.x = this.label3.x + 60;
         this.label4.y = this.label3.y;
         addChild(this.btn = new Button("",null,80));
         this.btn.x = 13;
         this.btn.y = 85;
         this.btn.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event("BloodWarAllocaItemClickRequestLock",true));
         var _loc2_:MovieClip = AssetManager.getMc("gemInlayEffect");
         this.addChild(_loc2_);
         addChild(this.effect = new LoopTimeMovieClip(_loc2_,"BloodWarAllocaItemOver",1,true));
         this.effect.x = 40;
         this.effect.y = 40;
         this.effect.addEventListener("BloodWarAllocaItemOver",this.onEffectEnd);
      }
      
      protected function onEffectEnd(param1:Event) : void
      {
         this.doClick();
      }
      
      protected function doClick() : void
      {
         this.dispatchEvent(new BloodWarEvent(BloodWarEvent.BLOOD_ALLOCA_ITEM_CLICK,{
            "index":this.index,
            "viewType":this.viewType
         },true));
      }
      
      public function setData(param1:int, param2:Object) : void
      {
         var _loc3_:XML = null;
         this.doSetData(param1,param2);
      }
      
      public function doSetData(param1:int, param2:Object) : void
      {
         var proxy:BloodWarProxy = null;
         var langArr2:Array = null;
         var id:int = 0;
         var xml:XML = null;
         var me:Boolean = false;
         var index:int = param1;
         var data:Object = param2;
         proxy = Facade.getInstance().retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         this.index = index;
         this.data = data;
         langArr2 = [Globalization.getString("bloodwar.44"),Globalization.getString("bloodwar.45"),Globalization.getString("bloodwar.46"),Globalization.getString("bloodwar.47")];
         id = int(data[0]);
         xml = XmlManager.blood_properties.blood_properties.(@id == id)[0];
         this.viewType = int(xml.@viewTpye);
         this.label1.htmlText = StringUtil.substitute(langArr3[int(xml.@viewTpye)],int(xml.@viewTpye) != 3 ? this.currentValueArr()[int(xml.@viewTpye)] / 100 : this.currentValueArr()[int(xml.@viewTpye)]);
         this.label2.htmlText = StringUtil.substitute(langArr1[int(xml.@viewTpye)],int(xml.@viewTpye) != 3 ? int(xml.@num) / 100 : int(xml.@num));
         this.label3.text = Globalization.getString("bloodwar.48");
         this.label4.htmlText = StringUtil.substitute("×{0}",int(xml.@needStars));
         if(xml == null || int(xml.@viewTpye) > 3 || int(xml.@viewTpye) < 0 || !langArr2[int(xml.@viewTpye)])
         {
            throw new Error("err blood_properties ! id is :" + id);
         }
         try
         {
            this.btn.text = langArr2[int(xml.@viewTpye)];
         }
         catch(e:Error)
         {
            1 + 1;
         }
         me = Boolean(proxy.userDic[MainData.getInstance().userData.uid].leader);
         if(!me || proxy.remainStar < int(xml.@needStars))
         {
            this.btn.mouseChildren = this.btn.mouseEnabled = false;
            this.btn.filters = [FilterLib.enbaleFilter];
         }
      }
      
      public function currentValueArr() : Array
      {
         var _loc1_:BloodWarProxy = AppFacade.instance.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         return [_loc1_.attackAddon,_loc1_.defrencekAddon,_loc1_.bloodAddon,_loc1_.energyAddon];
      }
   }
}

