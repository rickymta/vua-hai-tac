package preferenceshop.view
{
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.GpButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import preferenceshop.mediator.PreferenceShopMediator;
   import preferenceshop.utils.Texture;
   
   public class PreferenceShopWindow extends PopUpWindow
   {
      
      public var _lvlComp:PreferenceLvlComp;
      
      public var _vipComp:PreferenceVipComp;
      
      public var _dayComp:PreferenceDayComp;
      
      public var dayBtn:GpButton;
      
      public var lvlBtn:GpButton;
      
      public var vipBtn:GpButton;
      
      private var timebgSkin:UISkin;
      
      private var timeLb:Label;
      
      public function PreferenceShopWindow()
      {
         super(796,489,UIManager.getUISkin(Texture.BG));
         setTitleImageData(AssetManager.getImgData(Texture.TITLE),25);
         this.titleBmp.x = 420;
         this.timebgSkin = UIManager.getUISkin(Texture.TIMEBG);
         this.timebgSkin.width = 470;
         this.timebgSkin.height = 23;
         addChild(this.timebgSkin);
         this.timebgSkin.x = 300;
         this.timebgSkin.y = this.titleBmp.y + 45;
         this.timeLb = new Label("",TextFormatLib.format_0xFFF000_12px);
         var _loc1_:String = XmlManager.preferenceShopXML.children().attribute("timeinfo");
         this.timeLb.text = _loc1_;
         addChild(this.timeLb);
         this.timeLb.x = this.timebgSkin.x + 30;
         this.timeLb.y = this.timebgSkin.y + 2;
         this.initUI();
         this.closeBtn.x -= 5;
         this.closeBtn.y = 40;
      }
      
      private function initUI() : void
      {
         this.dayBtn = new GpButton(UIManager.getMultiUISkin(Texture.DAYBTN));
         this.dayBtn.isCheck = true;
         addChild(this.dayBtn);
         this.dayBtn.x = 192;
         this.dayBtn.y = 295;
         this.lvlBtn = new GpButton(UIManager.getMultiUISkin(Texture.LVLBTN));
         addChild(this.lvlBtn);
         this.lvlBtn.x = this.dayBtn.x;
         this.lvlBtn.y = this.dayBtn.y + 55;
         this.vipBtn = new GpButton(UIManager.getMultiUISkin(Texture.VIPBTN));
         addChild(this.vipBtn);
         this.vipBtn.x = this.lvlBtn.x;
         this.vipBtn.y = this.lvlBtn.y + 55;
         this._dayComp = new PreferenceDayComp();
         this._dayComp.x = 285;
         this._dayComp.y = 75;
         addChild(this._dayComp);
         this._lvlComp = new PreferenceLvlComp();
         this._lvlComp.x = 285;
         this._lvlComp.y = 75;
         addChild(this._lvlComp);
         this._lvlComp.visible = false;
         this._vipComp = new PreferenceVipComp();
         this._vipComp.x = 285;
         this._vipComp.y = 75;
         addChild(this._vipComp);
         this._vipComp.visible = false;
         AppFacade.instance.registerMediator(new PreferenceShopMediator(this));
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(PreferenceShopMediator.NAME);
         super.dispose();
      }
      
      override public function get posHeight() : Number
      {
         return 489;
      }
      
      override public function get posWidth() : Number
      {
         return 796;
      }
   }
}

