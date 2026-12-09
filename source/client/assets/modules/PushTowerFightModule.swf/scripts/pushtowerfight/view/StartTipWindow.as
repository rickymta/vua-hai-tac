package pushtowerfight.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.ModuleName;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import pushtowerfight.model.DataProxy;
   import util.Globalization;
   import util.openModule;
   
   public class StartTipWindow extends PopUpWindow
   {
      
      public static const NAME:String = "StartTipWindow";
      
      private var textContent:Label;
      
      private var textContent1:Label;
      
      private var textContent2:Label;
      
      private var textContent3:Label;
      
      private var _dataProxy:DataProxy;
      
      private var btnOk:Button;
      
      public function StartTipWindow()
      {
         this.isLive = false;
         super(400,234,UIManager.getUISkin("win_blank"),false);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 10;
         _loc1_.y = 10;
         _loc1_.setSize(378,170);
         addChild(_loc1_);
         this.textContent = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.textContent.multiline = true;
         this.textContent.wordWrap = true;
         this.textContent.width = 377;
         this.textContent.text = Globalization.getString("PushTowerFightTuituPan.12");
         this.textContent.x = 15;
         this.textContent.y = 16;
         addChild(this.textContent);
         this.textContent1 = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.textContent1.multiline = true;
         this.textContent1.wordWrap = true;
         this.textContent1.width = 377;
         this.textContent1.text = Globalization.getString("PushTowerFightTuituPan.11");
         this.textContent1.x = 15;
         this.textContent1.y = this.textContent.y + this.textContent.height - 3;
         addChild(this.textContent1);
         this.textContent2 = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.textContent2.multiline = true;
         this.textContent2.wordWrap = true;
         this.textContent2.width = 377;
         this.textContent2.text = Globalization.getString("PushTowerFightTuituPan.10");
         this.textContent2.x = 15;
         this.textContent2.y = this.textContent1.y + this.textContent1.height - 3;
         addChild(this.textContent2);
         this.textContent3 = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.textContent3.multiline = true;
         this.textContent3.wordWrap = true;
         this.textContent3.width = 377;
         this.textContent3.text = Globalization.getString("PushTowerFightTuituPan.9");
         this.textContent3.x = 15;
         this.textContent3.y = this.textContent2.y + this.textContent2.height - 3;
         addChild(this.textContent3);
         this.btnOk = new Button(Globalization.getString("PushTowerFightTuituPan.8"),null,100,UIManager.getMultiUISkin("button_big"));
         this.btnOk.x = 136;
         this.btnOk.y = 192;
         addChild(this.btnOk);
         this.btnOk.addEventListener(MouseEvent.CLICK,this.btnOkHandler);
      }
      
      private function btnOkHandler(param1:MouseEvent) : void
      {
         this.close();
         this._dataProxy = AppFacade.instance.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._dataProxy.dataVO.firstIn = false;
         openModule(ModuleName.MODULE_PUSHCOPY_MONSTER_INFO,true,null,true,true);
      }
   }
}

