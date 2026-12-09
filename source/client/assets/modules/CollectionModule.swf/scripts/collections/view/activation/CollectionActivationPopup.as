package collections.view.activation
{
   import collections.proxy.CollectionProxy;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CollectionActivationPopup extends PopUpWindow
   {
      
      public static const NAME:String = "collections.CollectionActivationPopup";
      
      public var requireLbl:Label;
      
      public var needGoldLbl:Label;
      
      public var okBtn:Button;
      
      public var cancelBtn:Button;
      
      private var collectionId:int;
      
      public function CollectionActivationPopup()
      {
         super(290,389);
         setTitleImageData(UIManager.getUISkin("collection.activateTitle").bitmapData,6);
         var bg:UISkin = UIManager.getUISkin("group_bg");
         bg.width = 276;
         bg.height = 285;
         bg.x = 8;
         bg.y = 37;
         this.addChild(bg);
         this.requireLbl = new Label(Globalization.getString("collections.8"),TextFormatLib.format_0xFFF000_12px);
         this.requireLbl.x = 89;
         this.requireLbl.y = 49;
         addChild(this.requireLbl);
         this.needGoldLbl = new Label(Globalization.getString("collections.8"),TextFormatLib.format_0xFFF000_12px);
         this.needGoldLbl.x = 108;
         this.needGoldLbl.y = 326;
         addChild(this.needGoldLbl);
         this.okBtn = new Button(Globalization.getString("collections.9"),null,76,UIManager.getMultiUISkin("collections.btn"));
         this.okBtn.x = 60;
         this.okBtn.y = 349;
         this.addChild(this.okBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.onActivate);
         this.cancelBtn = new Button(Globalization.getString("collections.10"),null,76,UIManager.getMultiUISkin("collections.btn"));
         this.cancelBtn.x = 158;
         this.cancelBtn.y = 349;
         this.addChild(this.cancelBtn);
         this.cancelBtn.addEventListener(MouseEvent.CLICK,this.onCancel);
      }
      
      private function onActivate(event:MouseEvent) : void
      {
         var proxy:CollectionProxy = AppFacade.instance.retrieveProxy(CollectionProxy.NAME) as CollectionProxy;
         proxy.activate(this.collectionId);
         this.close();
      }
      
      public function setData(clazz:Class, data:XML, serverData:Object) : *
      {
         var s:ActivationRow = null;
         var ids:Array = data.@collection.split(",");
         var isQualified:Boolean = true;
         this.collectionId = data.@id;
         for(var i:int = 0; i < ids.length; i++)
         {
            s = new clazz();
            addChild(s);
            s.setData(ids[i],serverData);
            s.x = 24;
            s.y = 70 + i * 60;
            isQualified &&= s.isQualified;
         }
         this.okBtn.enabled = isQualified;
         this.requireLbl.text = StringUtil.substitute(Globalization.getString("collections.8"),data.@name);
         this.requireLbl.x = bg.x + bg.width / 2 - this.requireLbl.width / 2;
         this.needGoldLbl.text = StringUtil.substitute(Globalization.getString("collections.11"),data.@gold_active);
      }
      
      private function onCancel(event:MouseEvent) : void
      {
         this.close();
      }
   }
}

