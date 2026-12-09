package mmo.utils.dataLoader.loadTypes
{
   import flash.events.Event;
   import flash.utils.ByteArray;
   
   public class XmlLoader extends BinaryLoader
   {
      
      public function XmlLoader()
      {
         super();
      }
      
      override protected function completeHandler(param1:Event) : void
      {
         var event:Event = param1;
         var brForXml:ByteArray = ByteArray(urlLoader.data);
         try
         {
            this._data = new XML(brForXml);
         }
         catch(err:Error)
         {
            throw new Error("解析xml文件有误:" + this.loadUrl);
         }
         this.dispatchEvent(event);
      }
   }
}

