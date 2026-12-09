package captain.mvc.view
{
   import captain.mvc.data.VassalData;
   import game.data.group.HeroDataUtil;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class VassalHead extends UISprite
   {
      
      private var vassal_id:int;
      
      private var _data:VassalData;
      
      private var icon:Icon;
      
      private var m_master:UISkin;
      
      private var bg:UISkin;
      
      public function VassalHead()
      {
         super();
         this.bg = UIManager.getUISkin("formation_bg");
         addChild(this.bg);
         this.icon = new Icon();
         this.icon.setMask(50,50);
         addChild(this.icon);
      }
      
      public function setData(param1:VassalData, param2:Boolean = false) : void
      {
         this._data = param1;
         if(param2)
         {
            this.m_master = this.m_master || UIManager.getUISkin("master");
            this.m_master.x = -10;
            this.m_master.y = -5;
            addChild(this.m_master);
         }
         if(!this._data)
         {
            param2 && this.icon.setData(UIManager.getUISkin("sail_vassle_none"));
            return;
         }
         this.icon.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroSmallHeadImgBytid(this._data.htid)));
      }
      
      override public function set filters(param1:Array) : void
      {
         this.bg.filters = param1;
      }
      
      public function clearInfo() : void
      {
         this._data = null;
         this.filters = [];
         this.name = "";
         this.icon.clear();
         this.m_master && this.m_master.parent && removeChild(this.m_master);
      }
      
      public function get data() : VassalData
      {
         return this._data;
      }
   }
}

