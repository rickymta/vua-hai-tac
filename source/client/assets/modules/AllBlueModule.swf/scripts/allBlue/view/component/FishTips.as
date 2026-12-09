package allBlue.view.component
{
   import allBlue.util.AllBlueUtil;
   import com.greensock.TweenLite;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UrlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   
   public class FishTips extends UISprite
   {
      
      public function FishTips()
      {
         super();
      }
      
      public function showTips(param1:Object, param2:Point = null) : void
      {
         var tipText:Label;
         var itemInfo:Object = param1;
         var point:Point = param2;
         var getItemNum:int = int(itemInfo.item_num);
         var tempId:int = int(itemInfo.item_template_id);
         var itemTemp:IBasicInterface = ItemManager.getInstance().getItemTemplate(String(tempId));
         var itemSmallUrl:String = UrlManager.getAllBlueIMG("fishSmall" + tempId);
         var itemName:String = itemTemp.name;
         var color:uint = uint(ItemQualityInfo.getQualityColor(itemTemp.quality));
         var itemColor:String = MessageReceive.parseColor(color);
         var textFilter:GlowFilter = AllBlueUtil.getTextFilterByQuality(itemTemp.quality);
         var iconSize:Array = AllBlueUtil.getSmallFishSizeById(tempId);
         var fishIcon:Icon = new Icon();
         fishIcon.setData(UrlManager.getAllBlueIMG("fishSmall" + tempId));
         this.addChild(fishIcon);
         tipText = new Label("",TextFormatLib.format_0xfcff00_18px,[textFilter]);
         tipText.htmlText = StringUtil.substitute("<font color=\'{0}\'>[{1}]</font> +{2}",itemColor,itemName,getItemNum);
         tipText.x = iconSize[0] + 20;
         tipText.y = iconSize[1] - tipText.height >> 1;
         this.addChild(tipText);
         if(point != null)
         {
            this.x = point.x;
            this.y = point.y;
         }
         else
         {
            this.x = Core.stgW - this.width >> 1;
            this.y = 200;
         }
         Core.topView.addChild(this);
         TweenLite.to(this,3.5,{
            "delay":1,
            "alpha":0,
            "y":this.y - 40,
            "onComplete":function():void
            {
               this.parent && this.parent.removeChild(this);
               dispose();
            }
         });
      }
   }
}

